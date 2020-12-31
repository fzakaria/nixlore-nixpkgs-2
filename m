From: "Nima" <nmv@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcrypt: update license to GPL 3
Date: Thu, 31 Dec 2020 01:20:19 +0000
Message-ID: <108009.patch.dcc390fb103b@nixpkgs.nixlore.dev>
In-Reply-To: <108009@nixpkgs.nixlore.dev>
References: <108009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108009/commits/dcc390fb103b75493a7f476e390682e9ddfd7210
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release 2.6.8 is using GNU GPL V3, not V2
---
 pkgs/tools/misc/mcrypt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mcrypt/default.nix b/pkgs/tools/misc/mcrypt/default.nix
index 03225710c510..b2237ce04839 100644
--- a/pkgs/tools/misc/mcrypt/default.nix
+++ b/pkgs/tools/misc/mcrypt/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
       ever-wider range of algorithms and modes.
     '';
     homepage = "http://mcrypt.sourceforge.net";
-    license = stdenv.lib.licenses.gpl2;
+    license = stdenv.lib.licenses.gpl3Only;
     platforms = stdenv.lib.platforms.all;
     maintainers = [ stdenv.lib.maintainers.qknight ];
   };
