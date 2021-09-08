From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/top-level: Check activation script syntax
Date: Wed, 08 Sep 2021 18:09:37 +0000
Message-ID: <137120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137120
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a good idea. We need to do this because we can't use `pkgs.writeShellScript` since that would lead to an infinite recursion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137120
base-commit: 739c25621f94f0e892e5ed33ba4f2196ccc05e64
