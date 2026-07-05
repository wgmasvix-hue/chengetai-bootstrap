#!/usr/bin/env bash
set -e

echo "========================================"
echo "   ChengetAi Deploy Bootstrap"
echo "========================================"

if ! command -v git >/dev/null; then
  apt-get update
  apt-get install -y git
fi

INSTALL_DIR=/opt/chengetai-deploy

if [ ! -d "$INSTALL_DIR" ]; then
  echo "Cloning ChengetAi Deploy..."
  git clone git@github.com:wgmasvix-hue/Chengetai-deploy.git "$INSTALL_DIR"
fi

cd "$INSTALL_DIR"

sudo ./install-cli.sh

echo ""
echo "========================================"
echo "Installation Complete"
echo "Run:"
echo "  chengetai"
echo "========================================"
