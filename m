From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enableRedistributableFirmware: add rtw89-firmware
Date: Mon, 02 Aug 2021 15:25:23 +0000
Message-ID: <132431.patch.749620cd4f80@nixpkgs.nixlore.dev>
In-Reply-To: <132431@nixpkgs.nixlore.dev>
References: <132431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132431/commits/749620cd4f8001d1509c6af150814515003f3e72
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/all-firmware.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 524dae57010b..a4e4fa8d0ed3 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -58,6 +58,7 @@ in {
         rtl8723bs-firmware
         rtl8761b-firmware
         rtw88-firmware
+        rtw89-firmware
         zd1211fw
         alsa-firmware
         sof-firmware
