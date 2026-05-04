#!/usr/bin/env bash
set -euo pipefail

REPO="vcanaa/utilities"
BRANCH="main"
SCRIPT_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}/gdrive/gdrive-dl"
INSTALL_DIR="${HOME}/.local/bin"

# Verify Python 3 is available
if ! command -v python3 &>/dev/null; then
    echo "Error: python3 is required but not found." >&2
    exit 1
fi

mkdir -p "${INSTALL_DIR}"
curl -fsSL "${SCRIPT_URL}" -o "${INSTALL_DIR}/gdrive-dl"
chmod +x "${INSTALL_DIR}/gdrive-dl"

# Install Python dependencies
python3 -m pip install -q --user \
    google-auth \
    google-auth-oauthlib \
    google-api-python-client

# Warn if install dir is not in PATH
if [[ ":${PATH}:" != *":${INSTALL_DIR}:"* ]]; then
    echo ""
    echo "  Add this to your shell profile (~/.bashrc, ~/.zshrc, etc.):"
    echo "    export PATH=\"\${HOME}/.local/bin:\${PATH}\""
    echo ""
fi

echo "gdrive-dl installed."
echo "Next: run 'gdrive-dl --setup' to configure your Google API credentials."
