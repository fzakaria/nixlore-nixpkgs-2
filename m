From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxqt.pcmanfm-qt: add qtimageformats plugin
Date: Fri, 01 Jul 2022 17:27:09 +0000
Message-ID: <179826.patch.4e9369f65e5b@nixpkgs.nixlore.dev>
In-Reply-To: <179826@nixpkgs.nixlore.dev>
References: <179826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179826/commits/4e9369f65e5babf442ded90dcf0f4ebe919df869
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the qtimageformats plugin to provide thumbnailing support for some
additional formats, including TIFF and WEBP. Closure size increases
by 650KiB to 530MiB.
---
 pkgs/desktops/lxqt/pcmanfm-qt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
index ad74d0fca704..e5f3246b06bb 100644
--- a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
@@ -7,6 +7,7 @@
 , qtbase
 , qttools
 , qtx11extras
+, qtimageformats
 , libfm-qt
 , menu-cache
 , lxmenu-data
@@ -34,6 +35,7 @@ mkDerivation rec {
     qtbase
     qttools
     qtx11extras
+    qtimageformats # add-on module to support more image file formats
     libfm-qt
     libfm-qt
     menu-cache
