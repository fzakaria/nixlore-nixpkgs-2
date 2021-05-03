From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: make sure all Haskell files are present
Date: Mon, 03 May 2021 06:17:42 +0000
Message-ID: <121567.patch.d48f259ec7e4@nixpkgs.nixlore.dev>
In-Reply-To: <121567@nixpkgs.nixlore.dev>
References: <121567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121567/commits/d48f259ec7e4e161f66d3c52d4c1166ca893b3ce
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS  | 9 ++++++---
 .github/labeler.yml | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index ce3062ec4403..6cde8c6fde0d 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -79,9 +79,12 @@
 /pkgs/development/tools/poetry2nix @adisbladis
 
 # Haskell
-/pkgs/development/compilers/ghc    @cdepillabout @sternenseemann @maralorn
-/pkgs/development/haskell-modules  @cdepillabout @sternenseemann @maralorn
-/pkgs/test/haskell                 @cdepillabout @sternenseemann @maralorn
+/doc/languages-frameworks/haskell.section.md  @cdepillabout @sternenseemann @maralorn
+/maintainers/scripts/haskell                  @cdepillabout @sternenseemann @maralorn
+/pkgs/development/compilers/ghc               @cdepillabout @sternenseemann @maralorn
+/pkgs/development/haskell-modules             @cdepillabout @sternenseemann @maralorn
+/pkgs/test/haskell                            @cdepillabout @sternenseemann @maralorn
+/pkgs/top-level/haskell-packages.nix          @cdepillabout @sternenseemann @maralorn
 
 # Perl
 /pkgs/development/interpreters/perl @volth @stigtsp
diff --git a/.github/labeler.yml b/.github/labeler.yml
index b9b9954a2be8..ef95fe668321 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -50,11 +50,12 @@
 
 "6.topic: haskell":
   - doc/languages-frameworks/haskell.section.md
+  - maintainers/scripts/haskell/**/*
   - pkgs/development/compilers/ghc/**/*
   - pkgs/development/haskell-modules/**/*
   - pkgs/development/tools/haskell/**/*
-  - pkgs/top-level/haskell-packages.nix
   - pkgs/test/haskell/**/*
+  - pkgs/top-level/haskell-packages.nix
 
 "6.topic: kernel":
   - pkgs/build-support/kernel/**/*
