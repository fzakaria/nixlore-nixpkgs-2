From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.johnnycanencrypt: 0.12.0 -> 0.13.0
Date: Sat, 25 Feb 2023 12:35:37 +0000
Message-ID: <218236.patch.167aaacbe7cc@nixpkgs.nixlore.dev>
In-Reply-To: <218236@nixpkgs.nixlore.dev>
References: <218236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218236/commits/167aaacbe7cc691e5b0ec42928afa2b1ccf4a8c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kushaldas/johnnycanencrypt/blob/v0.13.0/changelog.md
---
 .../development/python-modules/johnnycanencrypt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
index d7c179c8041d..4e41ddeaf22c 100644
--- a/pkgs/development/python-modules/johnnycanencrypt/default.nix
+++ b/pkgs/development/python-modules/johnnycanencrypt/default.nix
@@ -17,18 +17,18 @@
 
 buildPythonPackage rec {
   pname = "johnnycanencrypt";
-  version = "0.12.0";
+  version = "0.13.0";
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aGhM/uyYE7l0h6L00qp+HRUVaj7s/tnHWIHJpLAkmR4=";
+    hash = "sha256-ckdM0LicUMZFt3bIsCCsWQeiinNSB5ZJ9Lv1PsHNRDY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-fcwDxkUFtA6LS77xdLktNnZJXmyl/ZzArvIW69SPpmI=";
+    hash = "sha256-ngrobmIgGLyJVw0hq1cDRa3uzxyFML2VGTJvnIQhliA=";
   };
 
   format = "pyproject";
