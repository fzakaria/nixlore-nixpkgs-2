From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.xml2rfc: add missing input
Date: Sat, 21 Jan 2023 15:46:35 +0000
Message-ID: <211952.patch.2acca392a201@nixpkgs.nixlore.dev>
In-Reply-To: <211952@nixpkgs.nixlore.dev>
References: <211952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211952/commits/2acca392a20123d0e89226b77d9d44bd0d9cdf09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xml2rfc/default.nix        | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
index 9406183651b1..8eba965ec7d1 100644
--- a/pkgs/development/python-modules/xml2rfc/default.nix
+++ b/pkgs/development/python-modules/xml2rfc/default.nix
@@ -1,27 +1,27 @@
 { lib
+, appdirs
 , buildPythonPackage
+, configargparse
+, decorator
+, dict2xml
 , fetchFromGitHub
-, pythonOlder
-, intervaltree
-, pyflakes
-, requests
-, lxml
 , google-i18n-address
-, pycountry
 , html5lib
-, six
-, kitchen
-, pypdf2
-, dict2xml
-, weasyprint
-, pyyaml
+, intervaltree
 , jinja2
-, configargparse
-, appdirs
-, decorator
+, lxml
+, markupsafe
 , pycairo
+, pycountry
+, pyflakes
+, pypdf2
 , pytestCheckHook
 , python-fontconfig
+, pythonOlder
+, pyyaml
+, requests
+, six
+, wcwidth
 }:
 
 buildPythonPackage rec {
@@ -47,22 +47,22 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
+    appdirs
+    configargparse
+    dict2xml
+    google-i18n-address
+    html5lib
     intervaltree
     jinja2
+    lxml
+    markupsafe
+    pycountry
     pyflakes
+    pypdf2
     pyyaml
     requests
-    lxml
-    google-i18n-address
-    pycountry
-    html5lib
     six
-    kitchen
-    pypdf2
-    dict2xml
-    weasyprint
-    configargparse
-    appdirs
+    wcwidth
   ];
 
   checkInputs = [
