From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] clang_16: Reference the correct LLVM packages version (16 vs. 15)
Date: Sat, 06 May 2023 12:01:32 +0000
Message-ID: <230327.patch.347836e2aa2b@nixpkgs.nixlore.dev>
In-Reply-To: <230327@nixpkgs.nixlore.dev>
References: <230327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230327/commits/347836e2aa2b1e9ad6e3e6ba9bbb819c4ecfdc33
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kept separate from 2c627d9c7022 to skip CI for this trivial change.

(cherry picked from commit 46d395e1df1a08ebb1ece5b1f1722492aceb5cd8)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbb250fb9af6..3e2620ce5611 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13592,7 +13592,7 @@ with pkgs;
   clang_13 = llvmPackages_13.clang;
   clang_14 = llvmPackages_14.clang;
   clang_15 = llvmPackages_15.clang;
-  clang_16 = llvmPackages_15.clang;
+  clang_16 = llvmPackages_16.clang;
 
   clang-tools = callPackage ../development/tools/clang-tools {
     llvmPackages = llvmPackages_latest;
