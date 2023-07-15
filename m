From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kgalkowski@comscore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] sbcl.pkgs: update to Quicklisp dist from June 2023
Date: Sat, 15 Jul 2023 17:20:14 +0000
Message-ID: <243684.patch.0d84933bfe2f@nixpkgs.nixlore.dev>
In-Reply-To: <243684@nixpkgs.nixlore.dev>
References: <243684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243684/commits/0d84933bfe2fec2a5de540c07287ab69428409da
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules/import/database/sqlite.lisp  |    2 -
 .../import/repository/quicklisp.lisp          |    9 +-
 pkgs/development/lisp-modules/imported.nix    | 6658 ++++++++++-------
 pkgs/development/lisp-modules/packages.nix    |   67 +-
 .../patches/log4cl-fix-build.patch            |    5 -
 pkgs/development/lisp-modules/ql.nix          |    3 -
 6 files changed, 3957 insertions(+), 2787 deletions(-)
 delete mode 100644 pkgs/development/lisp-modules/patches/log4cl-fix-build.patch

[nixlore: this patch is 596655 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules/import/database/sqlite.lisp b/pkgs/development/lisp-modules/import/database/sqlite.lisp
diff --git a/pkgs/development/lisp-modules/import/repository/quicklisp.lisp b/pkgs/development/lisp-modules/import/repository/quicklisp.lisp
diff --git a/pkgs/development/lisp-modules/imported.nix b/pkgs/development/lisp-modules/imported.nix
diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
diff --git a/pkgs/development/lisp-modules/patches/log4cl-fix-build.patch b/pkgs/development/lisp-modules/patches/log4cl-fix-build.patch
diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0d84933bfe2fec2a5de540c07287ab69428409da.patch
