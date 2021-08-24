From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Tue, 24 Aug 2021 21:21:53 +0000
Message-ID: <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
In-Reply-To: <135599@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599/commits/e7ba48d87d033de36cd8796ee136f36a99758ee0
X-GitHub-Login: noetarbouriech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/staruml/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
index 6da6c1d352a8..ab28b8777f44 100644
--- a/pkgs/tools/misc/staruml/default.nix
+++ b/pkgs/tools/misc/staruml/default.nix
@@ -9,15 +9,15 @@
 
 let
   LD_LIBRARY_PATH = lib.makeLibraryPath [
-  glib gtk3 xorg.libXdamage
-  xorg.libX11 xorg.libxcb xorg.libXcomposite
-  xorg.libXcursor xorg.libXext xorg.libXfixes
-  xorg.libXi xorg.libXrender xorg.libXtst
-  nss nspr atk at-spi2-atk dbus
-  gdk-pixbuf pango cairo
-  xorg.libXrandr expat libdrm
-  mesa alsa-lib at-spi2-core
-  cups
+    glib gtk3 xorg.libXdamage
+    xorg.libX11 xorg.libxcb xorg.libXcomposite
+    xorg.libXcursor xorg.libXext xorg.libXfixes
+    xorg.libXi xorg.libXrender xorg.libXtst
+    nss nspr atk at-spi2-atk dbus
+    gdk-pixbuf pango cairo
+    xorg.libXrandr expat libdrm
+    mesa alsa-lib at-spi2-core
+    cups
   ];
 in
 stdenv.mkDerivation rec {
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
     description = "A sophisticated software modeler";
     homepage = "https://staruml.io/";
     license = licenses.unfree;
+    maintainers = with maintainers; [ ];
     platforms = [ "x86_64-linux" ];
   };
 }
