From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wpsoffice: remove unnecessary build inputs
Date: Tue, 16 May 2023 14:12:57 +0000
Message-ID: <232244.patch.34ebe7048028@nixpkgs.nixlore.dev>
In-Reply-To: <232244@nixpkgs.nixlore.dev>
References: <232244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232244/commits/34ebe70480280f09059fbdb75b4d88900e823bf3
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/wpsoffice/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index 1c2923c0d329..e1b0b94479d7 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -10,10 +10,8 @@
 , nspr
 , mesa
 , libtiff
-, libxslt
 , udev
 , gtk3
-, gdk-pixbuf
 , qtbase
 , xorg
 , cups
@@ -49,18 +47,12 @@ stdenv.mkDerivation rec {
     nspr
     mesa
     libtiff
-    libxslt
     udev
     gtk3
-    gdk-pixbuf
     qtbase
     xorg.libXdamage
     xorg.libXtst
-    xorg.libXrandr
-    xorg.libXcomposite
     xorg.libXv
-    cups
-    pango
   ];
 
   dontWrapQtApps = true;
