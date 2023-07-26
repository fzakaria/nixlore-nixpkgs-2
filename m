From: "Mike Taves" <mwtoews@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: update meta.description and meta.homepage
Date: Wed, 26 Jul 2023 02:22:30 +0000
Message-ID: <245468.patch.e8481eb4b7b8@nixpkgs.nixlore.dev>
In-Reply-To: <245468@nixpkgs.nixlore.dev>
References: <245468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245468/commits/e8481eb4b7b8ffe51381612b544ac8c2d68a208d
X-GitHub-Login: mwtoews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/geos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
index c3c5b17372e0..3cbd514cc0ff 100644
--- a/pkgs/development/libraries/geos/default.nix
+++ b/pkgs/development/libraries/geos/default.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = with lib; {
-    description = "C++ port of the Java Topology Suite (JTS)";
-    homepage = "https://trac.osgeo.org/geos";
+    description = "C/C++ library for computational geometry with a focus on algorithms used in geographic information systems (GIS) software";
+    homepage = "https://libgeos.org";
     license = licenses.lgpl21Only;
     maintainers = teams.geospatial.members;
     pkgConfigModules = [ "geos" ];
