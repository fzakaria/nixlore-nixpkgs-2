From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thermald: 2.4.3 -> 2.4.6
Date: Sun, 15 Aug 2021 11:36:09 +0000
Message-ID: <134171.patch.953c19369be8@nixpkgs.nixlore.dev>
In-Reply-To: <134171@nixpkgs.nixlore.dev>
References: <134171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134171/commits/953c19369be8b1069722c0146284e0297b8c3279
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/thermald/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
index 4d2ca811837d..312c31d671c0 100644
--- a/pkgs/tools/system/thermald/default.nix
+++ b/pkgs/tools/system/thermald/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "thermald";
-  version = "2.4.3";
+  version = "2.4.6";
 
   outputs = [ "out" "devdoc" ];
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "intel";
     repo = "thermal_daemon";
     rev = "v${version}";
-    sha256 = "sha256-CPrk2r3C4WG+y3KzWf6xWhfNdDgEigki62iAXu+DccU=";
+    sha256 = "sha256-ZknZznoYVX3dNBIUvER6odv5eNrCV3//CXH1ypCf6tE=";
   };
 
   nativeBuildInputs = [
