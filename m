From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lxqt.lximage-qt: add qtimageformats plugin
Date: Fri, 01 Jul 2022 17:27:08 +0000
Message-ID: <179826.patch.782b85a9c24f@nixpkgs.nixlore.dev>
In-Reply-To: <179826@nixpkgs.nixlore.dev>
References: <179826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179826/commits/782b85a9c24fb137a710840954f489614599249e
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the qtimageformats plugin to provide viewing support for some
additional formats, including TIFF and WEBP. Closure size increases
by 650KiB to 530MiB.
---
 pkgs/desktops/lxqt/lximage-qt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lxqt/lximage-qt/default.nix b/pkgs/desktops/lxqt/lximage-qt/default.nix
index 22f253ad9738..b83289056d90 100644
--- a/pkgs/desktops/lxqt/lximage-qt/default.nix
+++ b/pkgs/desktops/lxqt/lximage-qt/default.nix
@@ -7,6 +7,7 @@
 , qttools
 , qtx11extras
 , qtsvg
+, qtimageformats
 , xorg
 , lxqt-build-tools
 , libfm-qt
@@ -36,6 +37,7 @@ mkDerivation rec {
     qttools
     qtx11extras
     qtsvg
+    qtimageformats # add-on module to support more image file formats
     libfm-qt
     xorg.libpthreadstubs
     xorg.libXdmcp
