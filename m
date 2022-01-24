From: "Joshua Fern" <JoshuaFern@Protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citra: refactor & update
Date: Mon, 24 Jan 2022 14:29:50 +0000
Message-ID: <156525.patch.4f0696a7e43f@nixpkgs.nixlore.dev>
In-Reply-To: <156525@nixpkgs.nixlore.dev>
References: <156525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156525/commits/4f0696a7e43f42e471a756e236d725c5073e3d6d
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: IvarWithoutBones <ivar.scholten@protonmail.com>
---
 pkgs/misc/emulators/citra/base.nix            |  80 ++++++++++++
 .../emulators/citra/compatibility_list.json   |   1 +
 pkgs/misc/emulators/citra/default.nix         | 115 ++++--------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   9 +-
 5 files changed, 116 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/misc/emulators/citra/base.nix
 create mode 100644 pkgs/misc/emulators/citra/compatibility_list.json

[nixlore: this patch is 337017 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
diff --git a/pkgs/misc/emulators/citra/compatibility_list.json b/pkgs/misc/emulators/citra/compatibility_list.json
diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4f0696a7e43f42e471a756e236d725c5073e3d6d.patch
