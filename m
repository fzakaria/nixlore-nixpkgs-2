From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kmousetool: move meta attrset to the bottom
Date: Wed, 27 Apr 2022 10:18:30 +0000
Message-ID: <170594.patch.e2e571f6b93b@nixpkgs.nixlore.dev>
In-Reply-To: <170594@nixpkgs.nixlore.dev>
References: <170594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170594/commits/e2e571f6b93bdff718b113e38b878c7b9ba2f3d2
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kmousetool.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/kde/kmousetool.nix b/pkgs/applications/kde/kmousetool.nix
index 9854bc9bf187..fb4323455b79 100644
--- a/pkgs/applications/kde/kmousetool.nix
+++ b/pkgs/applications/kde/kmousetool.nix
@@ -14,12 +14,6 @@
 
 mkDerivation {
   pname = "kmousetool";
-  meta = {
-    homepage = "https://github.com/KDE/kmousetool";
-    description = "Program that clicks the mouse for you";
-    license = with lib.licenses; [ gpl2 fdl12 ];
-    maintainers = [ lib.maintainers.jayesh-bhoot ];
-  };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
     ki18n
@@ -31,5 +25,11 @@ mkDerivation {
     libXtst
     libXt
   ];
+  meta = {
+    homepage = "https://github.com/KDE/kmousetool";
+    description = "Program that clicks the mouse for you";
+    license = with lib.licenses; [ gpl2 fdl12 ];
+    maintainers = [ lib.maintainers.jayesh-bhoot ];
+  };
 }
 
