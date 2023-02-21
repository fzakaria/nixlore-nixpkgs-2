From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python310Packages.owslib: update meta
Date: Tue, 21 Feb 2023 12:41:53 +0000
Message-ID: <217498.patch.f4f3680df62a@nixpkgs.nixlore.dev>
In-Reply-To: <217498@nixpkgs.nixlore.dev>
References: <217498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217498/commits/f4f3680df62a3c0842dcd07ea3d93706658aecbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/owslib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 7b18cc7cf0d8..5369d7b08b8d 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "client for Open Geospatial Consortium web service interface standards";
+    description = "Client for Open Geospatial Consortium web service interface standards";
     homepage = "https://www.osgeo.org/projects/owslib/";
     changelog = "https://github.com/geopython/OWSLib/blob/${version}/CHANGES.rst";
     license = licenses.bsd3;
