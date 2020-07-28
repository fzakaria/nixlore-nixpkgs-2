From: =?utf-8?q?Sebastian_W=C3=A5linder?= <s.walinder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] next: Added more gstreamer plugins
Date: Tue, 28 Jul 2020 14:58:28 +0000
Message-ID: <94083.patch.4bea790b9ce8@nixpkgs.nixlore.dev>
In-Reply-To: <94083@nixpkgs.nixlore.dev>
References: <94083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94083/commits/4bea790b9ce87e0e0019967cc7f06411e83d802b
X-GitHub-Login: walseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next now supports most video formats
---
 .../networking/browsers/next/next-gtk-webkit.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix b/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix
index 8039c5492408..316913be000c 100644
--- a/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix
+++ b/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix
@@ -27,8 +27,12 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     gtk3
     webkitgtk
-    gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
   ];
 
   makeFlags = [
