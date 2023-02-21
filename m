From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python310Packages.owslib: update meta
Date: Tue, 21 Feb 2023 12:41:47 +0000
Message-ID: <217498.patch.cc41774874f8@nixpkgs.nixlore.dev>
In-Reply-To: <217498@nixpkgs.nixlore.dev>
References: <217498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217498/commits/cc41774874f8fd2c0779443c1465093df5f289c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/owslib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 43eba07d130c..c37f4361f4b1 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -22,7 +22,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "client for Open Geospatial Consortium web service interface standards";
-    license = licenses.bsd3;
     homepage = "https://www.osgeo.org/projects/owslib/";
+    changelog = "https://github.com/geopython/OWSLib/blob/${version}/CHANGES.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
 }
