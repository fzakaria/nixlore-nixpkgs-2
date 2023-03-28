From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustc: remove unused inputs
Date: Tue, 28 Mar 2023 13:14:31 +0000
Message-ID: <223573.patch.6d1ac5ecad4e@nixpkgs.nixlore.dev>
In-Reply-To: <223573@nixpkgs.nixlore.dev>
References: <223573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223573/commits/6d1ac5ecad4efd7e71111b6cfcb25264892aa6da
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/1_68.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_68.nix b/pkgs/development/compilers/rust/1_68.nix
index 075accc2c293..d691a30c51b5 100644
--- a/pkgs/development/compilers/rust/1_68.nix
+++ b/pkgs/development/compilers/rust/1_68.nix
@@ -17,7 +17,6 @@
 , makeRustPlatform
 , llvmPackages_11
 , llvmPackages_15, llvm_15
-, fetchpatch
 } @ args:
 
 import ./default.nix {
@@ -61,4 +60,4 @@ import ./default.nix {
   rustcPatches = [ ];
 }
 
-(builtins.removeAttrs args [ "fetchpatch" "pkgsBuildHost" "llvmPackages_11" "llvmPackages_15" "llvm_15"])
+(builtins.removeAttrs args [ "pkgsBuildHost" "llvmPackages_11" "llvmPackages_15" "llvm_15"])
