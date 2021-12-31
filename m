From: "Joshua Fern" <JoshuaFern@Protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Citra: Refactor & Update
Date: Fri, 31 Dec 2021 13:45:15 +0000
Message-ID: <152936.patch.0dbbfaca2c86@nixpkgs.nixlore.dev>
In-Reply-To: <152936@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936/commits/0dbbfaca2c8653bb7cb1bca7f4e6c82c7bc067ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/base.nix            | 215 ++++++++++++++++++
 .../emulators/citra/compatibility_list.json   |   1 +
 pkgs/misc/emulators/citra/default.nix         | 115 +++-------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   9 +-
 5 files changed, 251 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/misc/emulators/citra/base.nix
 create mode 100644 pkgs/misc/emulators/citra/compatibility_list.json

[nixlore: this patch is 341278 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
diff --git a/pkgs/misc/emulators/citra/compatibility_list.json b/pkgs/misc/emulators/citra/compatibility_list.json
diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0dbbfaca2c8653bb7cb1bca7f4e6c82c7bc067ae.patch
