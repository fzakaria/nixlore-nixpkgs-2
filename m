From: "SaltyKitkat" <954537646@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux_xanmod_latest: 5.17.2 -> 5.17.6
Date: Tue, 10 May 2022 15:56:58 +0000
Message-ID: <172353.patch.c17d3f7cec21@nixpkgs.nixlore.dev>
In-Reply-To: <172353@nixpkgs.nixlore.dev>
References: <172353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172353/commits/c17d3f7cec21000d19dca9250ecb12c4aefa78ec
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 8464b9ad25f8..3d38c46e32d3 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -8,9 +8,9 @@ let
   };
 
   edgeVariant = {
-    version = "5.17.2";
+    version = "5.17.6";
     suffix = "xanmod1";
-    hash = "sha256-DK6yFZewqmr/BXFW5tqKXtWb1OLfqokZRQLOQxvBg6Q=";
+    hash = "sha256-wRPQ8/FLfub2DjfCwunofPvmReM5dQ4ij6U7ZnYxs6g=";
   };
 
   xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
