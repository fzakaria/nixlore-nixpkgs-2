From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Improve formatting
Date: Mon, 04 Jan 2021 18:41:35 +0000
Message-ID: <108414.patch.838a6ea496d2@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414/commits/838a6ea496d211819c0af67eedfff0c2d522cb76
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../gnome-3/extensions/buildGnomeExtension.nix   | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
index 5d406be109b2..1daa0f7edfc5 100644
--- a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
+++ b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
@@ -1,17 +1,17 @@
-{ pkgs, lib, stdenv, fetchurl, gnome3, unzip }:
+{ pkgs, lib, stdenv, fetchurl, unzip }:
 
 let
   buildGnomeExtension = {
     # Every gnome extension has a UUID. It's the name of the extension folder once unpacked
     # and can always be found in the metadata.json of every extension.
-    uuid,
-    name,
-    pname,
-    description,
+      uuid
+    , name
+    , pname
+    , description
     # extensions.gnome.org extension URL
-    link,
-    version,
-    sha256,
+    , link
+    , version
+    , sha256
   }:
 
   stdenv.mkDerivation {
