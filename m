From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_crystal:_1.0.0_=E2=86=92_1.1.1?=
Date: Wed, 13 Oct 2021 21:24:37 +0000
Message-ID: <141572.patch.8a9d300a102f@nixpkgs.nixlore.dev>
In-Reply-To: <141572@nixpkgs.nixlore.dev>
References: <141572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141572/commits/8a9d300a102f65e42c22a55d22650c1ce9cde6ac
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 8 +++++++-
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 11bf1cc96365..eb3551942af2 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -240,7 +240,13 @@ rec {
     binary = crystal_0_36;
   };
 
-  crystal = crystal_1_0;
+  crystal_1_1 = generic {
+    version = "1.1.1";
+    sha256 = "sha256-hhhT3reia8acZiPsflwfuD638Ll2JiXwMfES1TyGyNQ=";
+    binary = crystal_1_0;
+  };
+
+  crystal = crystal_1_1;
 
   crystal2nix = callPackage ./crystal2nix.nix { };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3197712d39a..63a295e28856 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11278,6 +11278,7 @@ with pkgs;
   })
     crystal_0_36
     crystal_1_0
+    crystal_1_1
     crystal;
 
   crystal2nix = callPackage ../development/compilers/crystal2nix { };
