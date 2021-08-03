From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [backport] vbox-image: add new option to set free space in image
Date: Tue, 03 Aug 2021 01:23:45 +0000
Message-ID: <132482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132482
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Backport of https://github.com/NixOS/nixpkgs/pull/131312 and https://github.com/NixOS/nixpkgs/pull/132345

Fixes https://github.com/NixOS/nixpkgs/issues/131128

Ping @samueldr @Lassulus @lukegb

###### Things done
- [x] Tested that `nix-build nixos/release.nix -A ova.x86_64-linux` newly has disk space when imported into VirtualBox

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132482
base-commit: b812e1f41391eb5224bd11aa18532ba00ab6dc42
