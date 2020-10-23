From: "Anton Arapov" <anton@deadbeef.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] uboot: (firmwareOdroidC2/C4) oneline and sort list of files to install
Date: Fri, 23 Oct 2020 11:02:07 +0000
Message-ID: <101454.patch.b38ab5519d49@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454/commits/b38ab5519d4996c76836ae19447aa41da599600d
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per review request

Signed-off-by: Anton Arapov <anton@deadbeef.mx>
---
 pkgs/misc/uboot/hardkernel-firmware.nix | 26 ++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/uboot/hardkernel-firmware.nix b/pkgs/misc/uboot/hardkernel-firmware.nix
index 78787a65c0b4..dece30fca045 100644
--- a/pkgs/misc/uboot/hardkernel-firmware.nix
+++ b/pkgs/misc/uboot/hardkernel-firmware.nix
@@ -98,8 +98,11 @@ in {
     '';
 
     filesToInstall = [
-      "build/scp_task/bl301.bin" "fip/gxb/bl30.bin" "fip/gxb/bl2.package"
-      "sd_fuse/sd_fusing.sh" "sd_fuse/bl1.bin.hardkernel"
+      "build/scp_task/bl301.bin"
+      "fip/gxb/bl2.package"
+      "fip/gxb/bl30.bin"
+      "sd_fuse/bl1.bin.hardkernel"
+      "sd_fuse/sd_fusing.sh"
     ];
 
     extraMeta.platforms = [ "aarch64-linux" ];
@@ -123,11 +126,20 @@ in {
     '';
 
     filesToInstall = [
-      "build/board/hardkernel/odroidc4/firmware/acs.bin" "build/scp_task/bl301.bin"
-      "fip/g12a/bl2.bin" "fip/g12a/bl30.bin" "fip/g12a/bl31.img"
-      "fip/g12a/ddr3_1d.fw" "fip/g12a/ddr4_1d.fw" "fip/g12a/ddr4_2d.fw"
-      "fip/g12a/lpddr3_1d.fw" "fip/g12a/lpddr4_1d.fw" "fip/g12a/lpddr4_2d.fw"
-      "fip/g12a/diag_lpddr4.fw" "fip/g12a/piei.fw" "fip/g12a/aml_ddr.fw"
+      "build/board/hardkernel/odroidc4/firmware/acs.bin"
+      "build/scp_task/bl301.bin"
+      "fip/g12a/aml_ddr.fw"
+      "fip/g12a/bl2.bin"
+      "fip/g12a/bl30.bin"
+      "fip/g12a/bl31.img"
+      "fip/g12a/ddr3_1d.fw"
+      "fip/g12a/ddr4_1d.fw"
+      "fip/g12a/ddr4_2d.fw"
+      "fip/g12a/diag_lpddr4.fw"
+      "fip/g12a/lpddr3_1d.fw"
+      "fip/g12a/lpddr4_1d.fw"
+      "fip/g12a/lpddr4_2d.fw"
+      "fip/g12a/piei.fw"
       "sd_fuse/sd_fusing.sh"
     ];
 
