From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_(nosql-workbench):_3.2.1_=E2=86=92_3.7.0?=
Date: Wed, 12 Jan 2022 20:21:01 +0000
Message-ID: <154802.patch.62b02894dcfe@nixpkgs.nixlore.dev>
In-Reply-To: <154802@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802/commits/62b02894dcfeeb2fc7c69a7351ee91d039800e6b
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nosql-workbench/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/nosql-workbench/default.nix b/pkgs/applications/misc/nosql-workbench/default.nix
index b75a6834652b..cf685f31cf72 100644
--- a/pkgs/applications/misc/nosql-workbench/default.nix
+++ b/pkgs/applications/misc/nosql-workbench/default.nix
@@ -3,13 +3,13 @@
 # Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
 let
   pname = "nosql-workbench";
-  version = "3.2.1";
+  version = "3.7.0";
   name = "${pname}-${version}";
 
   src = fetchurl {
     name = pname;
-    url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-linux-x86_64-${version}.AppImage";
-    sha256 = "c8qX5TTpocHIhv8Co6PXDt65PJLO6IItsIBXnASt5pY=";
+    url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-linux-${version}.AppImage";
+    sha256 = "sha256-Ls77f6i0uHbA8irHEnpz1Sit2m0CvrofepP9nMsBWvI=";
   };
 
   appimageContents = appimageTools.extract {
@@ -22,7 +22,7 @@ let
     comment = "NoSQL Workbench for Amazon DynamoDB is a cross-platform client-side application for modern database development and operations and is available for Windows and macOS.";
     desktopName = "NoSQL Workbench";
     genericName = "DB UI";
-    categories = "Development";
+    categories = ["Development"];
   };
 
 in
