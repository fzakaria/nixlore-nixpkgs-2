From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whitespace fixes
Date: Fri, 13 Nov 2020 18:13:07 +0000
Message-ID: <103730.patch.649a75ac6160@nixpkgs.nixlore.dev>
In-Reply-To: <103730@nixpkgs.nixlore.dev>
References: <103730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103730/commits/649a75ac6160ce94a7602ace37c479cf389cefdd
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bluespec/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                 | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
index c7c111004ea9..4abf9397690d 100644
--- a/pkgs/development/compilers/bluespec/default.nix
+++ b/pkgs/development/compilers/bluespec/default.nix
@@ -34,7 +34,7 @@ in stdenv.mkDerivation rec {
       repo   = "bsc";
       rev    = "103357f32cf63f2ca2b16ebc8e2c675ec5562464";
       sha256 = "sha256:1nynlnrdjgx9alr816spn3s1rvcsgcx56bqvvzklfgrh009rz95h";
-    }; 
+    };
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f20929e5537e..3ec7749c6705 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8676,7 +8676,7 @@ in
 
   binaryen = callPackage ../development/compilers/binaryen { };
 
-  bluespec = callPackage ../development/compilers/bluespec { 
+  bluespec = callPackage ../development/compilers/bluespec {
     gmp-static = gmp.override { withStatic = true; };
   };
 
