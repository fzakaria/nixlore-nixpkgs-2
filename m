From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.hibernate.x86_64-linux times out
Date: Thu, 15 Apr 2021 20:34:43 +0000
Message-ID: <119567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119567
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nix-build nixos/release-combined.nix -A nixos.tests.hibernate.x86_64-linux` hangs forever and eventually times out

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build nixos/release-combined.nix -A nixos.tests.hibernate.x86_64-linux

**Expected behavior**
A clear and concise description of what you expected to happen.

The test passes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119567
