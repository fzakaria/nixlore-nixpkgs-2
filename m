From: "Scott Olson" <scott@solson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove solson as maintainer
Date: Tue, 01 Jun 2021 19:27:09 +0000
Message-ID: <125279.patch.cdad975ce0b8@nixpkgs.nixlore.dev>
In-Reply-To: <125279@nixpkgs.nixlore.dev>
References: <125279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125279/commits/cdad975ce0b8927131197fb70e7760040de78fc4
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't actively use either of these packages. I kept myself in the
maintainers list because I expect to maintain new packages in the
future.
---
 pkgs/development/libraries/drumstick/default.nix | 2 +-
 pkgs/development/tools/cue/default.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/drumstick/default.nix b/pkgs/development/libraries/drumstick/default.nix
index d835606b7c86..7ef025f22f7a 100644
--- a/pkgs/development/libraries/drumstick/default.nix
+++ b/pkgs/development/libraries/drumstick/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    maintainers = with maintainers; [ solson ];
+    maintainers = [];
     description = "MIDI libraries for Qt5/C++";
     homepage = "http://drumstick.sourceforge.net/";
     license = licenses.gpl2Plus;
diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
index 08dada094ff4..5170297a4330 100644
--- a/pkgs/development/tools/cue/default.nix
+++ b/pkgs/development/tools/cue/default.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
   meta = {
     description = "A data constraint language which aims to simplify tasks involving defining and using data";
     homepage = "https://cuelang.org/";
-    maintainers = with lib.maintainers; [ solson ];
+    maintainers = [];
     license = lib.licenses.asl20;
   };
 }
