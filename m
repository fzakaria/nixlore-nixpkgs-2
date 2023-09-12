From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.1.47 -> 6.1.52
Date: Tue, 12 Sep 2023 21:20:02 +0000
Message-ID: <254824.patch.33a0b60335c4@nixpkgs.nixlore.dev>
In-Reply-To: <254824@nixpkgs.nixlore.dev>
References: <254824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254824/commits/33a0b60335c4898faa26008ccc97c879e28d8da2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cda839e95ec8d98f49eae0fd03dd9aaa38afb8a1)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 4a97d8f6ecf8..1e7b10f9db80 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -3,8 +3,8 @@
 let
   # These names are how they are designated in https://xanmod.org.
   ltsVariant = {
-    version = "6.1.47";
-    hash = "sha256-yF05EkQ/sAvmoNW2waxNJRGGB0gnL85fFdl6pc6U8Eo=";
+    version = "6.1.52";
+    hash = "sha256-uzBmgrjNto2CwqkxdFCPeEPQnPSUZEO2pYMnKe8rCfY=";
     variant = "lts";
   };
 
