From: "mat ess" <mat@mat.services>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Remove unused inherits
Date: Sat, 30 Jul 2022 21:13:17 +0000
Message-ID: <184041.patch.b154d3defcfe@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041/commits/b154d3defcfe68ddb674f98043ae8320203e1e34
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.2.4.nix | 2 +-
 pkgs/development/compilers/ghc/9.2.5.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.2.4.nix b/pkgs/development/compilers/ghc/9.2.4.nix
index d3c9e20e5d2c..6df468155f75 100644
--- a/pkgs/development/compilers/ghc/9.2.4.nix
+++ b/pkgs/development/compilers/ghc/9.2.4.nix
@@ -71,7 +71,7 @@ assert !enableNativeBignum -> gmp != null;
 assert (stdenv.targetPlatform != stdenv.hostPlatform) -> !enableHaddockProgram;
 
 let
-  inherit (stdenv) buildPlatform hostPlatform targetPlatform;
+  inherit (stdenv) hostPlatform targetPlatform;
 
   inherit (bootPkgs) ghc;
 
diff --git a/pkgs/development/compilers/ghc/9.2.5.nix b/pkgs/development/compilers/ghc/9.2.5.nix
index 99d37c5a75c1..c81c320c20f7 100644
--- a/pkgs/development/compilers/ghc/9.2.5.nix
+++ b/pkgs/development/compilers/ghc/9.2.5.nix
@@ -71,7 +71,7 @@ assert !enableNativeBignum -> gmp != null;
 assert (stdenv.targetPlatform != stdenv.hostPlatform) -> !enableHaddockProgram;
 
 let
-  inherit (stdenv) buildPlatform hostPlatform targetPlatform;
+  inherit (stdenv) hostPlatform targetPlatform;
 
   inherit (bootPkgs) ghc;
 
