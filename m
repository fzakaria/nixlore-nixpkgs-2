From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enableRedistributableFirmware: add rtw89-firmware
Date: Mon, 02 Aug 2021 15:56:42 +0000
Message-ID: <132432.patch.07255eea7b0b@nixpkgs.nixlore.dev>
In-Reply-To: <132432@nixpkgs.nixlore.dev>
References: <132432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132432/commits/07255eea7b0bd9df8d11cbbc404801160c49e972
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 749620cd4f8001d1509c6af150814515003f3e72)
---
 nixos/modules/hardware/all-firmware.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 3e88a4c20adc..d788480b0145 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -50,6 +50,7 @@ in {
         rtl8723bs-firmware
         rtl8761b-firmware
         rtw88-firmware
+        rtw89-firmware
         zd1211fw
         alsa-firmware
         sof-firmware
