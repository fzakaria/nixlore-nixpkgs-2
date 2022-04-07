From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <matthias.risze@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cdo: 1.9.10 -> 2.0.5
Date: Thu, 07 Apr 2022 17:32:53 +0000
Message-ID: <167743.patch.f1ef5784626c@nixpkgs.nixlore.dev>
In-Reply-To: <167743@nixpkgs.nixlore.dev>
References: <167743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167743/commits/f1ef5784626c56cff3b6b006d1fd7c4c63079156
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cdo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
index d13305d10b9e..6b87aa75e746 100644
--- a/pkgs/development/libraries/cdo/default.nix
+++ b/pkgs/development/libraries/cdo/default.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation rec {
   pname = "cdo";
-  version = "1.9.10";
+  version = "2.0.5";
 
   # Dependencies
   buildInputs = [ curl netcdf hdf5 ];
 
   src = fetchurl {
-    url = "https://code.mpimet.mpg.de/attachments/download/24638/${pname}-${version}.tar.gz";
-    sha256 = "sha256-zDnIm7tIHXs5RaBsVqhJIEcjX0asNjxPDZgPzN3mZ34=";
+    url = "https://code.mpimet.mpg.de/attachments/download/26823/${pname}-${version}.tar.gz";
+    sha256 = "sha256-7e678cOxofDGQtrmvIx2JODFS6vkYQZNxcfaykpbDc4=";
   };
 
  # Configure phase
