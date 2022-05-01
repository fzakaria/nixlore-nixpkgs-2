From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] nixos/installer/cd-dvd/system-tarball-pc: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:33 +0000
Message-ID: <171149.patch.5277339c2360@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/5277339c2360d8b15d841070ec9671083141a562
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/system-tarball-pc.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/system-tarball-pc.nix b/nixos/modules/installer/cd-dvd/system-tarball-pc.nix
index 674fb6c8a33c..02f2c2ea416a 100644
--- a/nixos/modules/installer/cd-dvd/system-tarball-pc.nix
+++ b/nixos/modules/installer/cd-dvd/system-tarball-pc.nix
@@ -117,9 +117,6 @@ in
     kernelPackages = pkgs.linuxKernel.packages.linux_3_4;
   };
 
-  # No grub for the tarball.
-  boot.loader.grub.enable = false;
-
   /* fake entry, just to have a happy stage-1. Users
      may boot without having stage-1 though */
   fileSystems.fake =
