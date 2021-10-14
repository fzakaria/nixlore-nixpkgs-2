From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_crystal:_1.0.0_=E2=86=92_1.1.1?=
Date: Thu, 14 Oct 2021 15:43:41 +0000
Message-ID: <141644.patch.2797da452caa@nixpkgs.nixlore.dev>
In-Reply-To: <141644@nixpkgs.nixlore.dev>
References: <141644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141644/commits/2797da452caad33871cbd52bc800e306777eb0c4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a9d300a102f65e42c22a55d22650c1ce9cde6ac)
---
 pkgs/development/compilers/crystal/default.nix | 8 +++++++-
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 8fc4a15efced..c717c5ecf953 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -276,7 +276,13 @@ rec {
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
index a382bf668687..a7b700b2a47d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10451,6 +10451,7 @@ in
     crystal_0_35
     crystal_0_36
     crystal_1_0
+    crystal_1_1
     crystal;
 
   crystal2nix = callPackage ../development/compilers/crystal2nix { };
