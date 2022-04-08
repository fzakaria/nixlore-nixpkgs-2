From: =?utf-8?q?Ng=C3=B4_Ng=E1=BB=8Dc_=C4=90=E1=BB=A9c_Huy?= <huyngo@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! ibus-bamboo: 0.7.0 -> 0.7.7
Date: Fri, 08 Apr 2022 17:07:02 +0000
Message-ID: <167901.patch.5ec971314eff@nixpkgs.nixlore.dev>
In-Reply-To: <167901@nixpkgs.nixlore.dev>
References: <167901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167901/commits/5ec971314effe2acf78332c584330c7efad28f37
X-GitHub-Login: Huy-Ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
index f736b9a45675..e67443d0367c 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    glib
-    gtk3
     gettext
     pkg-config
     wrapGAppsHook
@@ -31,6 +29,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    glib
+    gtk3
     xorg.libX11
     xorg.xorgproto
     xorg.libXtst
