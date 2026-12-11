From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trafilatura: 2.3.1 -> 2.4.0
Date: Fri, 11 Dec 2026 23:29:54 +0000
Message-ID: <601086.patch.ead8d4ff41cc@nixpkgs.nixlore.dev>
In-Reply-To: <601086@nixpkgs.nixlore.dev>
References: <601086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601086/commits/ead8d4ff41cca0f4ee2f6e3252970557460cce85
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/trafilatura/compare/v2.3.1...v2.4.0

Changelog: https://github.com/adbar/trafilatura/blob/v2.4.0/HISTORY.md
---
 pkgs/development/python-modules/trafilatura/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index 0ebf68d535da..ef574d5c3790 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -11,7 +11,6 @@
   charset-normalizer,
   courlan,
   htmldate,
-  justext,
   lxml,
   urllib3,
 
@@ -23,21 +22,19 @@
 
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
-    "charset_normalizer"
-    "lxml"
     "urllib3"
   ];
   dependencies = [
@@ -45,7 +42,6 @@ buildPythonPackage (finalAttrs: {
     charset-normalizer
     courlan
     htmldate
-    justext
     lxml
     urllib3
   ];
