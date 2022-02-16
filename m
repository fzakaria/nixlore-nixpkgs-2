From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lbry: 0.52.3 -> 0.52.4
Date: Wed, 16 Feb 2022 17:24:03 +0000
Message-ID: <160345.patch.7e79b91afd34@nixpkgs.nixlore.dev>
In-Reply-To: <160345@nixpkgs.nixlore.dev>
References: <160345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160345/commits/7e79b91afd34bac9a5aee84e7acab4559e2b1d00
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lbry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
index 7436460e5e13..460b0a176688 100644
--- a/pkgs/applications/video/lbry/default.nix
+++ b/pkgs/applications/video/lbry/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "lbry-desktop";
-  version = "0.52.3";
+  version = "0.52.4";
 in appimageTools.wrapAppImage rec {
   name = "${pname}-${version}";
 
@@ -12,7 +12,7 @@ in appimageTools.wrapAppImage rec {
     src = fetchurl {
       url = "https://github.com/lbryio/lbry-desktop/releases/download/v${version}/LBRY_${version}.AppImage";
       # Gotten from latest-linux.yml
-      sha512 = "BkTn4QVOspfOn4EzLEZzoTNY/Nh79didcaMMtz4PS1ZzvGy+Plt5Ml0W07utA/96xaYqz8iNfld817bHlqFKEg==";
+      sha512 = "TWRFCVktSKs5PORtm8FvM6qNWuiL/1HN98ilr1busVUGvain0QXGZwB/Dzvsox1c+X9VofUdapzozSOT6r58qw==";
     };
   };
 
