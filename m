From: "Natan Lao" <natanlao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] nixos/nvidia: fix hardware.nvidia.package example
Date: Fri, 18 Jun 2021 09:45:23 +0000
Message-ID: <127330.patch.b3ec6fd9592a@nixpkgs.nixlore.dev>
In-Reply-To: <127330@nixpkgs.nixlore.dev>
References: <127330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127330/commits/b3ec6fd9592a4285bf9e369c7f3bdacdd39220b3
X-GitHub-Login: jiphex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86a31cc9719ed409d523d4f738aa2a994d79ff9e)
---
 nixos/modules/hardware/video/nvidia.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 97accc7b99a0..2be9da8f42a1 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -92,7 +92,7 @@ in
       example = "PCI:4:0:0";
       description = ''
         Bus ID of the AMD APU. You can find it using lspci; for example if lspci
-	shows the AMD APU at "04:00.0", set this option to "PCI:4:0:0".
+        shows the AMD APU at "04:00.0", set this option to "PCI:4:0:0".
       '';
     };
 
@@ -159,7 +159,7 @@ in
       description = ''
         The NVIDIA X11 derivation to use.
       '';
-      example = "config.boot.kernelPackages.nvidiaPackages.legacy340";
+      example = "config.boot.kernelPackages.nvidiaPackages.legacy_340";
     };
   };
 
