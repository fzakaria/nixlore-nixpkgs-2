From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libgnome-keyring: remove maintainers
Date: Tue, 14 Feb 2023 22:32:58 +0000
Message-ID: <216386.patch.5ea14c1fb4fb@nixpkgs.nixlore.dev>
In-Reply-To: <216386@nixpkgs.nixlore.dev>
References: <216386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216386/commits/5ea14c1fb4fbc2ccf21edb1cc958cb4dc1103265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been deprecated for years and is not really maintained.
---
 pkgs/desktops/gnome/core/libgnome-keyring/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/libgnome-keyring/default.nix b/pkgs/desktops/gnome/core/libgnome-keyring/default.nix
index b12e1ad37c71..f6d2eb4bf63a 100644
--- a/pkgs/desktops/gnome/core/libgnome-keyring/default.nix
+++ b/pkgs/desktops/gnome/core/libgnome-keyring/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wiki.gnome.org/Projects/GnomeKeyring";
     license = with lib.licenses; [ gpl2Plus lgpl2Plus ];
     pkgConfigModules = [ "gnome-keyring-1" ];
-    inherit (glib.meta) platforms maintainers;
+    platforms = lib.platforms.unix;
+    maintainers = [];
 
     longDescription = ''
       gnome-keyring is a program that keeps password and other secrets for
