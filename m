From: "waelwindows" <waelwindows9922@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qtutilities: Add Darwin to supported platforms
Date: Fri, 14 Apr 2023 23:26:29 +0000
Message-ID: <226213.patch.1dffb0f91702@nixpkgs.nixlore.dev>
In-Reply-To: <226213@nixpkgs.nixlore.dev>
References: <226213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226213/commits/1dffb0f917025ef0447511eadcc0f2205ef799e1
X-GitHub-Login: Waelwindows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtutilities/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
index cc68ae8d9276..f6bdc39eec37 100644
--- a/pkgs/development/libraries/qtutilities/default.nix
+++ b/pkgs/development/libraries/qtutilities/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     description = "Common Qt related C++ classes and routines used by @Martchus' applications such as dialogs, widgets and models Topics";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ doronbehar ];
-    platforms   = platforms.linux;
+    platforms   = platforms.linux ++ platforms.darwin;
   };
 }
