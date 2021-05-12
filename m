From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep.gorm: 1.2.26 -> 1.2.28
Date: Wed, 12 May 2021 01:23:29 +0000
Message-ID: <122663.patch.c98977186b60@nixpkgs.nixlore.dev>
In-Reply-To: <122663@nixpkgs.nixlore.dev>
References: <122663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122663/commits/c98977186b60ab7b8d0b6e16ce355436a10ec6d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnustep/gorm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnustep/gorm/default.nix b/pkgs/desktops/gnustep/gorm/default.nix
index 3817edad36bd..c2eb18b49f92 100644
--- a/pkgs/desktops/gnustep/gorm/default.nix
+++ b/pkgs/desktops/gnustep/gorm/default.nix
@@ -1,13 +1,13 @@
 { fetchurl, base, back, gsmakeDerivation, gui }:
 let
-  version = "1.2.26";
+  version = "1.2.28";
 in
 gsmakeDerivation {
   name = "gorm-${version}";
 
   src = fetchurl {
     url = "ftp://ftp.gnustep.org/pub/gnustep/dev-apps/gorm-${version}.tar.gz";
-    sha256 = "063f8rlz8py931hfrh95jxvr68bzs33bvckfigzbagp73n892jnw";
+    sha256 = "sha256-ik83f1djfkFbL92T4JReNlL5wl9TIFqgytAZjtFTfDc=";
   };
   buildInputs = [ base back gui ];
 
