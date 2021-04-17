From: "Hernawan Fa'iz Abdillah" <hernawan.faiz.abdillah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome3.metacity: Fix missing xdamage
Date: Sat, 17 Apr 2021 07:09:06 +0000
Message-ID: <119690.patch.4cd296cf91c8@nixpkgs.nixlore.dev>
In-Reply-To: <119690@nixpkgs.nixlore.dev>
References: <119690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119690/commits/4cd296cf91c8fb05da111aef3cd3fbcead967a36
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/misc/metacity/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome-3/misc/metacity/default.nix b/pkgs/desktops/gnome-3/misc/metacity/default.nix
index d1b1aeec4c40..c74d57d9f4dd 100644
--- a/pkgs/desktops/gnome-3/misc/metacity/default.nix
+++ b/pkgs/desktops/gnome-3/misc/metacity/default.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     xorg.libXres
     xorg.libXpresent
+    xorg.libXdamage
     glib
     gsettings-desktop-schemas
     gtk3
