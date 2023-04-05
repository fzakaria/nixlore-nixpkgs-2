From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules: reduce number of packages build on Hydra
Date: Wed, 05 Apr 2023 15:14:05 +0000
Message-ID: <224832.patch.44b62979c740@nixpkgs.nixlore.dev>
In-Reply-To: <224832@nixpkgs.nixlore.dev>
References: <224832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224832/commits/44b62979c7406c313bdbef249e0e53d05a7fac13
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules/import/database/sqlite.lisp  |    10 +-
 .../lisp-modules/import/hydra.lisp            |   415 +
 pkgs/development/lisp-modules/import/nix.lisp |     2 +
 pkgs/development/lisp-modules/imported.nix    | 12773 ++++++++++++++++
 4 files changed, 13197 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/lisp-modules/import/hydra.lisp

[nixlore: this patch is 1567421 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules/import/database/sqlite.lisp b/pkgs/development/lisp-modules/import/database/sqlite.lisp
diff --git a/pkgs/development/lisp-modules/import/hydra.lisp b/pkgs/development/lisp-modules/import/hydra.lisp
diff --git a/pkgs/development/lisp-modules/import/nix.lisp b/pkgs/development/lisp-modules/import/nix.lisp
diff --git a/pkgs/development/lisp-modules/imported.nix b/pkgs/development/lisp-modules/imported.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/44b62979c7406c313bdbef249e0e53d05a7fac13.patch
