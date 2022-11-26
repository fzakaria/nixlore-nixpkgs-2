From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] klipper-firmware: use python3 only
Date: Sat, 26 Nov 2022 12:19:12 +0000
Message-ID: <203047.patch.4e42afec7e40@nixpkgs.nixlore.dev>
In-Reply-To: <203047@nixpkgs.nixlore.dev>
References: <203047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203047/commits/4e42afec7e40e78d0f15e70e272b1c2c4150f19c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 02677fc1e182a5d0611eea043265e9fdf5d54c27)
---
 pkgs/servers/klipper/klipper-firmware.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index 704a7310cb8c..3d37f91b11f6 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -6,7 +6,6 @@
 , libffi
 , libusb1
 , wxGTK30-gtk3
-, python2
 , python3
 , gcc-arm-embedded
 , klipper
@@ -20,7 +19,6 @@
   src = klipper.src;
 
   nativeBuildInputs = [
-    python2
     python3
     pkgsCross.avr.stdenv.cc
     gcc-arm-embedded
