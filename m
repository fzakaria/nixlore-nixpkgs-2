From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-firmware: migrate to wxGTK30
Date: Fri, 14 Oct 2022 04:33:32 +0000
Message-ID: <195908.patch.a0769e816ac8@nixpkgs.nixlore.dev>
In-Reply-To: <195908@nixpkgs.nixlore.dev>
References: <195908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195908/commits/a0769e816ac87cf7d6432f927cba1274359805f9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/klipper-firmware.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index f80cec0b687e..704a7310cb8c 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -5,7 +5,7 @@
 , bintools-unwrapped
 , libffi
 , libusb1
-, wxGTK
+, wxGTK30-gtk3
 , python2
 , python3
 , gcc-arm-embedded
@@ -30,7 +30,7 @@
     avrdude
     stm32flash
     pkg-config
-    wxGTK # Required for bossac
+    wxGTK30-gtk3 # Required for bossac
   ];
 
   preBuild = "cp ${firmwareConfig} ./.config";
