From: "Babeuh" <babeuh@rlglr.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] multiviewer-for-f1: 1.26.1 -> 1.26.2 Also sets meta.mainProgram
Date: Sat, 09 Sep 2023 06:51:22 +0000
Message-ID: <254184.patch.a1d2fda59733@nixpkgs.nixlore.dev>
In-Reply-To: <254184@nixpkgs.nixlore.dev>
References: <254184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254184/commits/a1d2fda597334af7f7d83e98149b59c3945ba9d0
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c09b601800f8543697f5c341f927108fc1e7ff93)
---
 pkgs/applications/video/multiviewer-for-f1/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
index f888d77057fe..7a51720ec5d8 100644
--- a/pkgs/applications/video/multiviewer-for-f1/default.nix
+++ b/pkgs/applications/video/multiviewer-for-f1/default.nix
@@ -22,17 +22,16 @@
 , pango
 , xorg
 }:
-
 let
-  id = "123097753";
+  id = "123219506";
 in
 stdenvNoCC.mkDerivation rec {
   pname = "multiviewer-for-f1";
-  version = "1.26.1";
+  version = "1.26.2";
 
   src = fetchurl {
     url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
-    sha256 = "sha256-VS1oDqib0XCEVDVt72GGz1ikwZJYnn6enAylh54PrDI=";
+    sha256 = "sha256-nibPVqc4B3PHF/3wR5FsYZGVkkReQjy+4glfdnBysSU=";
   };
 
   nativeBuildInputs = [
@@ -98,6 +97,7 @@ stdenvNoCC.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ babeuh ];
     platforms = [ "x86_64-linux" ];
+    mainProgram = "multiviewer-for-f1";
   };
 }
 
