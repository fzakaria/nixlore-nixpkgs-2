From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/compilers/spirv-llvm-translator/default.nix
Date: Tue, 13 Jul 2021 20:16:52 +0000
Message-ID: <130127.patch.41f1ab2ca53e@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127/commits/41f1ab2ca53ec0b07b2f9ed615989c412640c43f
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/spirv-llvm-translator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index 98c059392115..a9359cd12728 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -26,7 +26,7 @@ llvmPackages_12.stdenv.mkDerivation rec {
     "-DLLVM_INCLUDE_TESTS=ON"
     "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
   ];
-  # also make `llvm-spirv`
+
   postBuild = ''
     make llvm-spirv
   '';
