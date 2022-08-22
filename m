From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] perlPackages: Fix eval
Date: Mon, 22 Aug 2022 09:38:01 +0000
Message-ID: <187842.patch.5c2ed8f381b4@nixpkgs.nixlore.dev>
In-Reply-To: <187842@nixpkgs.nixlore.dev>
References: <187842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187842/commits/5c2ed8f381b48c8b706b43e22bdd43b5d627b4a4
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 89cf73ce3264..7d447919ef9f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3906,7 +3906,7 @@ let
     };
     meta = {
       description = "Interface to LZMA decompression library";
-      license = with lib.licenses; [ artistic1 gpl1Plus gpl21Plus ];
+      license = with lib.licenses; [ artistic1 gpl1Plus lgpl21Plus ];
     };
   };
 
@@ -9206,7 +9206,7 @@ let
     propagatedBuildInputs = [ TextGlob ];
     meta = {
       description = "Nice wrapper for File::Find ala find(1)";
-      license = with lib.licenses; [ artistic1 gpl1Pluartistic1 gpl1Plus ];
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
@@ -10262,7 +10262,7 @@ let
     propagatedBuildInputs = [ pkgs.gnome2.gnome_vfs Glib ];
     meta = {
       description = "(DEPRECATED) Perl interface to the 2.x series of the GNOME VFS";
-      license = with lib.licenses; [ gpl21Plus ];
+      license = with lib.licenses; [ lgpl21Plus ];
     };
   };
 
@@ -15143,7 +15143,7 @@ let
     };
     meta = {
       description = "Temporarily set Config or XSConfig values";
-      license = with lib.licenses; [ artistic1 gpl1Plusartistic1 gpl1Plus  artistic2 ];
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
@@ -27224,7 +27224,7 @@ let
     propagatedBuildInputs = [ XMLLibXML ];
     meta = {
       description = "Interface to the GNOME libxslt library";
-      license = [ artistic1 gpl1Plus ];
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
