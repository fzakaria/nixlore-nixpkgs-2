From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gamehub: formatting
Date: Wed, 07 Oct 2020 14:03:54 +0000
Message-ID: <99957.patch.6e79dd97862c@nixpkgs.nixlore.dev>
In-Reply-To: <99957@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957/commits/6e79dd97862c5ecfc8d2ae3493bf25d6f167f2cc
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamehub/default.nix | 39 ++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index 1f4d7211009d..c9dd6c5f2549 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -1,6 +1,20 @@
-{ stdenv ,fetchFromGitHub ,
-  meson ,ninja ,vala ,pkg-config ,desktop-file-utils ,
-  glib ,gtk3 ,libgee ,libsoup ,json-glib ,sqlite ,webkitgtk ,libmanette ,libXtst ,wrapGAppsHook
+{ stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, vala
+, pkg-config
+, desktop-file-utils
+, glib
+, gtk3
+, libgee
+, libsoup
+, json-glib
+, sqlite
+, webkitgtk
+, libmanette
+, libXtst
+, wrapGAppsHook
 }:
 stdenv.mkDerivation rec {
   pname = "GameHub";
@@ -12,13 +26,24 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-QcpqGydNkmAPrPxp/52+D6MS1I7k+CKHxr3/tpCukP8=";
   };
   nativeBuildInputs = [
-    meson ninja vala pkg-config
-    desktop-file-utils wrapGAppsHook
+    meson
+    ninja
+    vala
+    pkg-config
+    desktop-file-utils
+    wrapGAppsHook
 
   ];
   propagatedBuildInputs = [
-    glib gtk3 libgee libsoup
-    json-glib sqlite webkitgtk libmanette libXtst
+    glib
+    gtk3
+    libgee
+    libsoup
+    json-glib
+    sqlite
+    webkitgtk
+    libmanette
+    libXtst
   ];
   meta = with stdenv.lib;{
     description = "All your games in one place";
