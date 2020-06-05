From: "Thenmozhi Ali" <thenmozhi@alsejk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mat2: gdk_pixbuf -> gdk-pixbuf
Date: Fri, 05 Jun 2020 03:08:27 +0000
Message-ID: <89521.patch.6eba1177465d@nixpkgs.nixlore.dev>
In-Reply-To: <89521@nixpkgs.nixlore.dev>
References: <89521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89521/commits/6eba1177465dc361c27833413ee01a7ea0fa87b5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mat2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/mat2/default.nix b/pkgs/tools/graphics/mat2/default.nix
index 1251e9df5d6b..a7550d467892 100644
--- a/pkgs/tools/graphics/mat2/default.nix
+++ b/pkgs/tools/graphics/mat2/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , poppler_gi
-, gdk_pixbuf
+, gdk-pixbuf
 , librsvg
 , ffmpeg
 , exiftool
@@ -33,7 +33,7 @@ in buildPythonApplication rec {
     exiftool
     gobject-introspection
     poppler_gi
-    gdk_pixbuf
+    gdk-pixbuf
   ];
 
   meta = {
