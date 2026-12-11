From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trafilatura: 2.3.1 -> 2.4.0
Date: Fri, 11 Dec 2026 23:29:54 +0000
Message-ID: <601086.patch.e3c0046d85bc@nixpkgs.nixlore.dev>
In-Reply-To: <601086@nixpkgs.nixlore.dev>
References: <601086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601086/commits/e3c0046d85bccc3797f39fba51035116c97f89f7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/trafilatura/compare/v2.3.1...v2.4.0

Changelog: https://github.com/adbar/trafilatura/blob/v2.4.0/HISTORY.md
---
 pkgs/development/python-modules/trafilatura/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index 0ebf68d535da..2de9fbd1ac9f 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -11,7 +11,6 @@
   charset-normalizer,
   courlan,
   htmldate,
-  justext,
   lxml,
   urllib3,
 
@@ -23,21 +22,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trafilatura";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adbar";
     repo = "trafilatura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VcS0x7lU7bHIyJJm+tQVa8Eypyu5cvXjZ+i3tG/N7z0=";
+    hash = "sha256-jsBq/8P1fZ3s/fTgUa8VokaQRHPuEucaRqEK5mOYv8g=";
   };
 
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
     "charset_normalizer"
-    "lxml"
     "urllib3"
   ];
   dependencies = [
@@ -45,7 +43,6 @@ buildPythonPackage (finalAttrs: {
     charset-normalizer
     courlan
     htmldate
-    justext
     lxml
     urllib3
   ];
