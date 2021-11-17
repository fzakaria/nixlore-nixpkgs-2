From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpsl: 0.21.0 -> 0.21.1
Date: Wed, 17 Nov 2021 01:10:31 +0000
Message-ID: <146332.patch.1c80fc24743a@nixpkgs.nixlore.dev>
In-Reply-To: <146332@nixpkgs.nixlore.dev>
References: <146332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146332/commits/1c80fc24743a5b88b9c35e9ae2beef766b296ef0
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpsl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
index 562820bed6a4..69a85b3e6045 100644
--- a/pkgs/development/libraries/libpsl/default.nix
+++ b/pkgs/development/libraries/libpsl/default.nix
@@ -21,11 +21,11 @@ let
     && !stdenv.isAarch64;
 in stdenv.mkDerivation rec {
   pname = "libpsl";
-  version = "0.21.0";
+  version = "0.21.1";
 
   src = fetchurl {
-    url = "https://github.com/rockdaboot/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.lz";
-    sha256 = "183hadbira0d2zvv8272lspy31dgm9x26z35c61s5axcd5wd9g9i";
+    url = "https://github.com/rockdaboot/${pname}/releases/download/${version}/${pname}-${version}.tar.lz";
+    sha256 = "sha256-ZEN11Ve7O4TEhd8trpjuOI/h4R+3UjAATkuGI7O4M6k=";
   };
 
   nativeBuildInputs = [
