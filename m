From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] uboot: add node on where rpi-cm4 patches come from
Date: Tue, 26 Apr 2022 22:30:55 +0000
Message-ID: <170528.patch.21b28447eb5b@nixpkgs.nixlore.dev>
In-Reply-To: <170528@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528/commits/21b28447eb5b32dbca7cfd51acf716bf41eb732c
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 23a79329b911..8b4e59b65ee4 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -424,6 +424,9 @@ in {
 
       CONFIG_USB_XHCI_BRCM=y
     '';
+    # These were taken from:
+    # https://github.com/home-assistant/operating-system/tree/dev/buildroot-external/board/raspberrypi/patches/uboot
+    # https://github.com/home-assistant/operating-system/tree/dev/buildroot-external/board/raspberrypi/yellow/patches/uboot
     extraPatches = [
       ./rpi-cm4/0001-rpi-add-NVMe-to-boot-order.patch
       ./rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
