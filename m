From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix trailing whitespace.
Date: Wed, 26 Aug 2020 14:29:43 +0000
Message-ID: <96379.patch.747d8182d7a8@nixpkgs.nixlore.dev>
In-Reply-To: <96379@nixpkgs.nixlore.dev>
References: <96379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96379/commits/747d8182d7a81f010a0d60931293dc7d893c0f3c
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wkhtmltopdf/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
index ac9567fca712..05739a6b2be1 100644
--- a/pkgs/tools/graphics/wkhtmltopdf/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf/default.nix
@@ -18,18 +18,18 @@
 #
 # Previously (before this solution here) we thought that individual versions
 # of wkhtmltopdf like 0.12.3, 0.12.4, 0.12.5 had different bugs that users
-# were experiencing, but the "patched QT" fix seems to have shown us that 
+# were experiencing, but the "patched QT" fix seems to have shown us that
 # NixOS (and our own builds) didn't properly include the patched QT version
 # all the time.
 #
 # As a history of this code, here are the bugs we had in our hands:
 #
-# * #128175 triggered a full review of this code and has shown us that 
-#   we maybe do not need pin the versions but need to be careful about 
+# * #128175 triggered a full review of this code and has shown us that
+#   we maybe do not need pin the versions but need to be careful about
 #   including the right version of QT.
 #
 
-let 
+let
   wkQt = qt4.overrideAttrs (oldAttrs: rec {
     name = "qt-mod-4.8.7-7480f44";
     enableParallelBuilding = true;
@@ -130,11 +130,11 @@ let
         -system-libjpeg
         -system-libpng
         -system-zlib
-        -webkit 
+        -webkit
         -xmlpatterns
       '';
   });
-in 
+in
 
 stdenv.mkDerivation rec {
   version = "0.12.6";
