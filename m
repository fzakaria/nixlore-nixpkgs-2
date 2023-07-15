From: "April John" <30842467+CutestNekoAqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] Update trelay license in nix source
Date: Sat, 15 Jul 2023 01:12:44 +0000
Message-ID: <243569.patch.f8e29d8efc4d@nixpkgs.nixlore.dev>
In-Reply-To: <243569@nixpkgs.nixlore.dev>
References: <243569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243569/commits/f8e29d8efc4d29223f68cd8e6bd32031c63c859b
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yaya <github@uwu.is>
---
 pkgs/os-specific/linux/trelay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/trelay/default.nix b/pkgs/os-specific/linux/trelay/default.nix
index 02f05f121255..e4caf96a4449 100644
--- a/pkgs/os-specific/linux/trelay/default.nix
+++ b/pkgs/os-specific/linux/trelay/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
       supposed to exit from.
     '';
     homepage = "https://github.com/openwrt/openwrt/tree/main/package/kernel/trelay";
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
     maintainers = [ maintainers.aprl ];
     platforms = platforms.linux;
   };
