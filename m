From: "Konstantin Astafurov" <konstantin.astafurov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chickenPackages_5: Remove ocaml dependency, switch to TOML
Date: Tue, 20 Dec 2022 00:35:38 +0000
Message-ID: <206949.patch.ca0335c064e5@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949/commits/ca0335c064e5cc5fd643be34e427c297da91f75a
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitattributes                                |    1 +
 .../compilers/chicken/5/chicken.nix           |    2 +-
 .../compilers/chicken/5/default.nix           |   19 +-
 .../development/compilers/chicken/5/deps.json | 5543 -----------------
 .../development/compilers/chicken/5/deps.toml | 3879 ++++++++++++
 .../compilers/chicken/5/read-egg.scm          |   40 +
 .../development/compilers/chicken/5/update.sh |   24 +-
 7 files changed, 3940 insertions(+), 5568 deletions(-)
 delete mode 100644 pkgs/development/compilers/chicken/5/deps.json
 create mode 100644 pkgs/development/compilers/chicken/5/deps.toml
 create mode 100755 pkgs/development/compilers/chicken/5/read-egg.scm

[nixlore: this patch is 276202 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/.gitattributes b/.gitattributes
diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
diff --git a/pkgs/development/compilers/chicken/5/deps.json b/pkgs/development/compilers/chicken/5/deps.json
diff --git a/pkgs/development/compilers/chicken/5/deps.toml b/pkgs/development/compilers/chicken/5/deps.toml
diff --git a/pkgs/development/compilers/chicken/5/read-egg.scm b/pkgs/development/compilers/chicken/5/read-egg.scm
diff --git a/pkgs/development/compilers/chicken/5/update.sh b/pkgs/development/compilers/chicken/5/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/ca0335c064e5cc5fd643be34e427c297da91f75a.patch
