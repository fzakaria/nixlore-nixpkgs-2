From: "SaltyKitkat" <954537646@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_xanmod_latest: 5.17.6 -> 5.17.7
Date: Tue, 10 May 2022 15:57:00 +0000
Message-ID: <172353.patch.58bd551075e5@nixpkgs.nixlore.dev>
In-Reply-To: <172353@nixpkgs.nixlore.dev>
References: <172353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172353/commits/58bd551075e5e75f3f0ea3f8db30b725a042f62e
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d674cd78e01e..949c7fef19b0 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -8,9 +8,9 @@ let
   };
 
   edgeVariant = {
-    version = "5.17.6";
+    version = "5.17.7";
     suffix = "xanmod1";
-    hash = "sha256-wRPQ8/FLfub2DjfCwunofPvmReM5dQ4ij6U7ZnYxs6g=";
+    hash = "sha256-YDUWXNyEXAcO+xwcl7/Vzw1pNaWoeGATbBY77xKOgw0=";
   };
 
   xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
