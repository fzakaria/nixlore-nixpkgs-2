From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/servers/misc/airsonic-advanced/default.nix
Date: Thu, 18 Nov 2021 09:58:00 +0000
Message-ID: <146476.patch.0c359f5a428e@nixpkgs.nixlore.dev>
In-Reply-To: <146476@nixpkgs.nixlore.dev>
References: <146476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146476/commits/0c359f5a428ed5290b7bafd5127e021589846fba
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/misc/airsonic-advanced/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/airsonic-advanced/default.nix b/pkgs/servers/misc/airsonic-advanced/default.nix
index eccf05b0a8ca..c0e495dbb040 100644
--- a/pkgs/servers/misc/airsonic-advanced/default.nix
+++ b/pkgs/servers/misc/airsonic-advanced/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, nixosTests }:
+{ lib, stdenvNoCC, fetchurl, nixosTests }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "airsonic-advanced";
