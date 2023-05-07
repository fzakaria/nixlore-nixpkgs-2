From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_python3Packages.freetype-py:_2.1.0.post1_=E2=86=92_?= =?utf-8?q?2.4.0?=
Date: Sun, 07 May 2023 10:48:58 +0000
Message-ID: <230494.patch.49638038c7cd@nixpkgs.nixlore.dev>
In-Reply-To: <230494@nixpkgs.nixlore.dev>
References: <230494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230494/commits/49638038c7cd433d09704f83364463946470fe47
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/freetype-py/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/freetype-py/default.nix b/pkgs/development/python-modules/freetype-py/default.nix
index ccc048c1fccb..9e621f4fc4bf 100644
--- a/pkgs/development/python-modules/freetype-py/default.nix
+++ b/pkgs/development/python-modules/freetype-py/default.nix
@@ -10,11 +10,12 @@
 
 buildPythonPackage rec {
   pname = "freetype-py";
-  version = "2.1.0.post1";
+  version = "2.4.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1k62fx53qrv9nb73mpqi2r11wzbx41qfv5qppvh6rylywnrknf3n";
+    extension = "zip";
+    hash = "sha256-itgRldL48zmrphcAzr+9d9760UnFH1m3WipeN4M64S4=";
   };
 
   patches = [
