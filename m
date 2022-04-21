From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] linux_xanmod: 5.15.30 -> 5.15.31
Date: Thu, 21 Apr 2022 14:42:09 +0000
Message-ID: <169587.patch.93ed753a9ac7@nixpkgs.nixlore.dev>
In-Reply-To: <169587@nixpkgs.nixlore.dev>
References: <169587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169587/commits/93ed753a9ac790df43ac44ecb8a19ff64871a694
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96c7dbbcd5af15d012e857808fdf6d3c63c133dc)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 81927a45e894..017b74069d9a 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -2,9 +2,9 @@
 
 let
   stableVariant = {
-    version = "5.15.30";
+    version = "5.15.31";
     suffix = "xanmod1";
-    hash = "sha256-j33P+bnR0xtKqNLXYfDZmsL8s0fEBsWUrFiV4+CaJyY=";
+    hash = "sha256-UWpbeuDmr0Xo3x03CpgTYitYFK9jKAIQ2Y5d5BcS6mQ=";
   };
 
   edgeVariant = {
