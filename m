From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] try unbreaking this too
Date: Sat, 07 May 2022 10:48:12 +0000
Message-ID: <171942.patch.4020f175d4d7@nixpkgs.nixlore.dev>
In-Reply-To: <171942@nixpkgs.nixlore.dev>
References: <171942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171942/commits/4020f175d4d70954d4e3ba8674259bdd2696723c
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/14/libunwind/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/14/libunwind/default.nix b/pkgs/development/compilers/llvm/14/libunwind/default.nix
index 109b92f1e027..c6d9eda5e474 100644
--- a/pkgs/development/compilers/llvm/14/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/14/libunwind/default.nix
@@ -43,6 +43,5 @@ stdenv.mkDerivation rec {
       I). It is a dependency of the C++ ABI library, and sometimes is a
       dependency of other runtimes.
     '';
-    broken = true; # TODO: gnu-install-dirs.patch fails to apply
   };
 }
