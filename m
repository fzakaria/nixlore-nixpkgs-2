From: "Mike Placentra" <m@mikepii.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.0-1148 -> 2.0-1169
Date: Tue, 29 Nov 2022 01:00:29 +0000
Message-ID: <203540.patch.0f17b394ab4d@nixpkgs.nixlore.dev>
In-Reply-To: <203540@nixpkgs.nixlore.dev>
References: <203540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203540/commits/0f17b394ab4d77b7fe2650e25e0701d77935a880
X-GitHub-Login: mikepii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roon 2.0.5 release

https://community.roonlabs.com/t/roon-2-0-5-and-arc-1-0-5-are-live/224612
---
 pkgs/servers/roon-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
index 1558cd863b10..a1ce5c876d36 100644
--- a/pkgs/servers/roon-server/default.nix
+++ b/pkgs/servers/roon-server/default.nix
@@ -15,7 +15,7 @@
 , stdenv
 }:
 let
-  version = "2.0-1148";
+  version = "2.0-1169";
   urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "0" ] version;
 in
 stdenv.mkDerivation {
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-TTewFN2VsBcoGwBwZ4wWRQd68nF0sfNHAcAOiyK/bd8=";
+    hash = "sha256-5XOE0XYKwlAuSgZ4iRISp2QcEN54LvYfL1OTZl3eWm0=";
   };
 
   dontConfigure = true;
