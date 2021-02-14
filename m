From: =?utf-8?q?Hl=C3=B6=C3=B0ver_Sigur=C3=B0sson?= <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fix license meta
Date: Sun, 14 Feb 2021 08:12:02 +0000
Message-ID: <113093.patch.05af647258bf@nixpkgs.nixlore.dev>
In-Reply-To: <113093@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093/commits/05af647258bfc861ab28a78b62950a421b6fba70
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/mbp-modules/mbp2018-bridge-drv/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
index acf7f38e12db..258f4296e2e0 100644
--- a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
+++ b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
       A driver for MacBook models 2018 and newer, implementing the VHCI (required for mouse/keyboard/etc.) and audio functionality.
     '';
     homepage = "https://github.com/MCMrARM/mbp2018-bridge-drv";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Only;
     platforms = platforms.linux;
     maintainers = [ lib.maintainers.hlolli ];
   };
