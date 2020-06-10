From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.ExtUtilsPkgConfig is broken on master
Date: Wed, 10 Jun 2020 19:54:48 +0000
Message-ID: <90084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90084
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A perlPackages.ExtUtilsPkgConfig`

This is a bit annoying, as `perlPackages.ExtUtilsPkgConfig` -> `rxvt-unicode-plugins.bidi` -> `rxvt-unicode`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90084
