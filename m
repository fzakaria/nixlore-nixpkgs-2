From: "Max Schorradt" <schorradt@tech-effect.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia: remove deleted useGlamor option
Date: Wed, 24 Aug 2022 19:31:04 +0000
Message-ID: <188215.patch.2461a6233430@nixpkgs.nixlore.dev>
In-Reply-To: <188215@nixpkgs.nixlore.dev>
References: <188215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188215/commits/2461a6233430ce84fbd79958ab290318521de865
X-GitHub-Login: Mechtecs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 8c6c97f9b21d..c51f9c0b214b 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -260,8 +260,6 @@ in
     # - Configure the display manager to run specific `xrandr` commands which will
     #   configure/enable displays connected to the Intel iGPU / AMD APU.
 
-    services.xserver.useGlamor = mkDefault offloadCfg.enable;
-
     services.xserver.drivers = let
     in optional primeEnabled {
       name = igpuDriver;
