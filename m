From: "Jason Hilton" <jhilton@toyon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upgrade llvmPackageLatest from 11 to 12
Date: Tue, 22 Jun 2021 20:40:08 +0000
Message-ID: <127828.patch.4c29b58387fe@nixpkgs.nixlore.dev>
In-Reply-To: <127828@nixpkgs.nixlore.dev>
References: <127828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127828/commits/4c29b58387fe25bc9205cae54348809a00333d7c
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f9f5d146e27..f96123e7ff4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11611,7 +11611,7 @@ in
     stdenv = gcc7Stdenv;
   }));
 
-  llvmPackages_latest = llvmPackages_11;
+  llvmPackages_latest = llvmPackages_12;
 
   llvmPackages_rocm = recurseIntoAttrs (callPackage ../development/compilers/llvm/rocm { });
 
