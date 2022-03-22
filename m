From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] linux_xanmod_latest: 5.17.0 -> 5.17.1
Date: Tue, 22 Mar 2022 11:13:11 +0000
Message-ID: <165257.patch.3280363b2f9e@nixpkgs.nixlore.dev>
In-Reply-To: <165257@nixpkgs.nixlore.dev>
References: <165257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165257/commits/3280363b2f9e85aaedd179f6b30e0c28281ef863
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index b4e7ff8ceb75..0797d80dd6f4 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -8,9 +8,9 @@ let
   };
 
   edgeVariant = {
-    version = "5.17.0";
+    version = "5.17.1";
     suffix = "xanmod1";
-    hash = "sha256-tVwc6vx3SAToasbCCz8IuESfHd3NvPM34FrzbBK7Sfc=";
+    hash = "sha256-yRRvoH25ju9TZnlO7AS5JEFjM0oP4JYb89Ie7xGPisA=";
   };
 
   xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
