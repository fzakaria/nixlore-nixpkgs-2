From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxedo-control-center: init at 1.1.2
Date: Thu, 26 Aug 2021 23:48:27 +0000
Message-ID: <135841.patch.67b6d9ba7a25@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841/commits/67b6d9ba7a2501b6a14809ced5248556bba2622d
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based off work from:
https://github.com/Vodurden/devbox/blob/f06f565286e069ec5c58c222c97e37f0f7c5b551/nix/modules/nixos/tuxedo-control-center.nix

Editing has taken place in https://github.com/blitz/tuxedo-nixos/ and
can be seen there.
---
 .../linux/tuxedo-control-center/default.nix   |   177 +
 .../node-composition.nix                      |    17 +
 .../linux/tuxedo-control-center/node-env.nix  |   588 +
 .../tuxedo-control-center/node-packages.nix   | 12520 ++++++++++++++++
 .../linux/tuxedo-control-center/update.sh     |    33 +
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 13337 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tuxedo-control-center/default.nix
 create mode 100644 pkgs/os-specific/linux/tuxedo-control-center/node-composition.nix
 create mode 100644 pkgs/os-specific/linux/tuxedo-control-center/node-env.nix
 create mode 100644 pkgs/os-specific/linux/tuxedo-control-center/node-packages.nix
 create mode 100755 pkgs/os-specific/linux/tuxedo-control-center/update.sh

[nixlore: this patch is 488457 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/os-specific/linux/tuxedo-control-center/default.nix b/pkgs/os-specific/linux/tuxedo-control-center/default.nix
diff --git a/pkgs/os-specific/linux/tuxedo-control-center/node-composition.nix b/pkgs/os-specific/linux/tuxedo-control-center/node-composition.nix
diff --git a/pkgs/os-specific/linux/tuxedo-control-center/node-env.nix b/pkgs/os-specific/linux/tuxedo-control-center/node-env.nix
diff --git a/pkgs/os-specific/linux/tuxedo-control-center/node-packages.nix b/pkgs/os-specific/linux/tuxedo-control-center/node-packages.nix
diff --git a/pkgs/os-specific/linux/tuxedo-control-center/update.sh b/pkgs/os-specific/linux/tuxedo-control-center/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/67b6d9ba7a2501b6a14809ced5248556bba2622d.patch
