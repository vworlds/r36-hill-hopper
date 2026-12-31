#!/usr/bin/env bash
# Runs make_assets.py (needs Pillow) in Docker: the laptop needs nothing installed.
set -euo pipefail
cd -- "$(dirname -- "$0")/.."   # the game's folder
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/game" -w /game python:3.12-slim sh -c \
    'pip install -q --no-cache-dir --target /tmp/py pillow >/dev/null 2>&1 && PYTHONPATH=/tmp/py python art/make_assets.py'
