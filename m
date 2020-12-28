From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dconf: remove libxml2
Date: Mon, 28 Dec 2020 16:00:08 +0000
Message-ID: <107808.patch.195bb483dd1b@nixpkgs.nixlore.dev>
In-Reply-To: <107808@nixpkgs.nixlore.dev>
References: <107808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107808/commits/195bb483dd1bb33dbfd223bd084869a82b4b2831
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be required anymore (?)
---
 pkgs/development/libraries/dconf/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
index 993e9b8f053a..4b574a17f789 100644
--- a/pkgs/development/libraries/dconf/default.nix
+++ b/pkgs/development/libraries/dconf/default.nix
@@ -10,7 +10,6 @@
 , bash-completion
 , dbus
 , gnome3
-, libxml2
 , gtk-doc
 , docbook-xsl-nons
 , docbook_xml_dtd_42
@@ -36,7 +35,6 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     libxslt
-    libxml2
     glib
     docbook-xsl-nons
     docbook_xml_dtd_42
