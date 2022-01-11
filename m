From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuxedo-keyboard: improve description
Date: Tue, 11 Jan 2022 20:08:25 +0000
Message-ID: <154644.patch.42266754d645@nixpkgs.nixlore.dev>
In-Reply-To: <154644@nixpkgs.nixlore.dev>
References: <154644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154644/commits/42266754d64560cb060b3cbf0c58efa7acf9b4de
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thomas Blank <blanky0230@gmail.com>
---
 pkgs/os-specific/linux/tuxedo-keyboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
index af09744bb06f..f122aaf641db 100644
--- a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
       This driver provides support for Fn keys, brightness/color/mode for most TUXEDO
       keyboards (except white backlight-only models).
 
-      Use the hardware.tuxedo-keyboard NixOS module to use this driver.
+      Can be used with the "hardware.tuxedo-keyboard" NixOS module.
     '';
     homepage = "https://github.com/tuxedocomputers/tuxedo-keyboard/";
     license = licenses.gpl3Plus;
