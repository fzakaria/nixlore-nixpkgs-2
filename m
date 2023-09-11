From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] runelite: 2.6.8 -> 2.6.9
Date: Mon, 11 Sep 2023 22:37:33 +0000
Message-ID: <254634.patch.56a843852bb4@nixpkgs.nixlore.dev>
In-Reply-To: <254634@nixpkgs.nixlore.dev>
References: <254634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254634/commits/56a843852bb40aec9545269476f94fc95062e8a0
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runelite/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
index 5b362304a84b..f6d8a9c198ba 100644
--- a/pkgs/games/runelite/default.nix
+++ b/pkgs/games/runelite/default.nix
@@ -1,12 +1,20 @@
-{ lib, stdenv, makeDesktopItem, fetchurl, makeWrapper, xorg, jre, }:
+{ lib
+, stdenv
+, makeDesktopItem
+, fetchurl
+, makeWrapper
+, xorg
+, jre
+,
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "runelite";
-  version = "2.6.8";
+  version = "2.6.9";
 
   jar = fetchurl {
     url = "https://github.com/runelite/launcher/releases/download/${finalAttrs.version}/RuneLite.jar";
-    hash = "sha256-reqTRYXmpfxwo5MkxQFdifldFpTY0ascTPXA4mSvluM=";
+    hash = "sha256-91iBBviXM3tJN/jRgcOzUuTAr9VrKnW55uYrNW7eB5Q=";
   };
 
   icon = fetchurl {
