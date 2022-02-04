From: "colons" <colons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd fails to build on Darwin
Date: Fri, 04 Feb 2022 15:22:25 +0000
Message-ID: <158135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158135
X-GitHub-Login: colons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mpd is failing to build both for me locally and on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/mpd.x86_64-darwin

### Steps to reproduce

i have an old version of mpd installed, and im running `nix-env --upgrade mpd`. i see similar output about `OSXOutputPlugin.cxx` locally as appears in the hydra build

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158135
