From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] typo
Date: Tue, 28 Feb 2023 11:07:26 +0000
Message-ID: <218789.patch.064ae037046e@nixpkgs.nixlore.dev>
In-Reply-To: <218789@nixpkgs.nixlore.dev>
References: <218789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218789/commits/064ae037046e18e5cb4a7a957d1d60d44564c763
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../uboot/0001-configs-rpi-allow-for-bigger-kernels.patch    | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch b/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
index 82d6acd579b5..731471657dc5 100644
--- a/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
+++ b/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
@@ -3,7 +3,7 @@ Author: takov751 <takov751@tutanota.com>
 Date:   Tue Feb 28 12:38:06 2023 +0000
 
     patch kernel size
-
+---
 diff --git a/include/configs/rpi.h b/include/configs/rpi.h
 index 4da982f735..a187d25e81 100644
 --- a/include/configs/rpi.h
@@ -35,4 +35,5 @@ index 4da982f735..a187d25e81 100644
 +       "ramdisk_addr_r=0x04800000\0"
  
  #if IS_ENABLED(CONFIG_CMD_MMC)
-        #define BOOT_TARGET_MMC(func) \
\ No newline at end of file
+        #define BOOT_TARGET_MMC(func) \
+---
\ No newline at end of file
