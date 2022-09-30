From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules-new: bring over changes from nix-cl
Date: Fri, 30 Sep 2022 19:11:52 +0000
Message-ID: <193754.patch.3185bc703638@nixpkgs.nixlore.dev>
In-Reply-To: <193754@nixpkgs.nixlore.dev>
References: <193754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193754/commits/3185bc7036387d88931620deb0b95c69d0ef8029
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/Uthar/nix-cl/commit/60dbe8f643eced491762bca2cf2ff5b0f998fdb3
---
 .../import/database/sqlite.lisp               |     4 +-
 .../lisp-modules-new/import/main.lisp         |     2 +-
 .../development/lisp-modules-new/imported.nix | 13185 +++++++++++-----
 .../lisp-modules-new/lisp-packages.nix        |    40 +-
 .../development/lisp-modules-new/packages.nix |   107 +-
 .../cl-liballegro-nuklear-missing-dll.patch   |    17 +
 pkgs/development/lisp-modules-new/ql.nix      |    15 +-
 pkgs/top-level/all-packages.nix               |     3 +-
 8 files changed, 9261 insertions(+), 4112 deletions(-)
 create mode 100644 pkgs/development/lisp-modules-new/patches/cl-liballegro-nuklear-missing-dll.patch

[nixlore: this patch is 1116924 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules-new/import/database/sqlite.lisp b/pkgs/development/lisp-modules-new/import/database/sqlite.lisp
diff --git a/pkgs/development/lisp-modules-new/import/main.lisp b/pkgs/development/lisp-modules-new/import/main.lisp
diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
diff --git a/pkgs/development/lisp-modules-new/lisp-packages.nix b/pkgs/development/lisp-modules-new/lisp-packages.nix
diff --git a/pkgs/development/lisp-modules-new/packages.nix b/pkgs/development/lisp-modules-new/packages.nix
diff --git a/pkgs/development/lisp-modules-new/patches/cl-liballegro-nuklear-missing-dll.patch b/pkgs/development/lisp-modules-new/patches/cl-liballegro-nuklear-missing-dll.patch
diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3185bc7036387d88931620deb0b95c69d0ef8029.patch
