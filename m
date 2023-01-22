From: "serge-sans-paille" <serge.guelton@telecom-bretagne.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xtl: 7.0.2 -> 7.0.5
Date: Sun, 22 Jan 2023 12:22:01 +0000
Message-ID: <212100.patch.6af2f6efc919@nixpkgs.nixlore.dev>
In-Reply-To: <212100@nixpkgs.nixlore.dev>
References: <212100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212100/commits/6af2f6efc919ab0ec5f92119b43985c51d81b629
X-GitHub-Login: serge-sans-paille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xtensor-stack/xtl/releases/tag/0.7.5
---
 pkgs/development/libraries/xtl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/xtl/default.nix b/pkgs/development/libraries/xtl/default.nix
index 7bd07c2433d4..a6d8a327c837 100644
--- a/pkgs/development/libraries/xtl/default.nix
+++ b/pkgs/development/libraries/xtl/default.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "xtl";
-  version = "0.7.2";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "xtensor-stack";
     repo = "xtl";
     rev = version;
-    sha256 = "177ym67sz544wdylksfkkpi6bqn34kagycfnb3cv0nkmpipqj9lg";
+    sha256 = "huCmkWyasB9EV32waBB9IY86LsSjggp0b6Wz5Op+l4w=" ;
   };
 
   nativeBuildInputs = [ cmake ];
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   checkTarget = "xtest";
 
   meta = with lib; {
-    description = "Basic tools (containers, algorithms) used by other quantstack packages";
+    description = "Basic tools (containers, algorithms) used by other QuantStack packages";
     homepage = "https://github.com/xtensor-stack/xtl";
     license = licenses.bsd3;
     maintainers = with maintainers; [ cpcloud ];
