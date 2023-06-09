From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.easyocr: 1.6.2 -> 1.7.0
Date: Fri, 09 Jun 2023 21:22:43 +0000
Message-ID: <236928.patch.2163573a469f@nixpkgs.nixlore.dev>
In-Reply-To: <236928@nixpkgs.nixlore.dev>
References: <236928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236928/commits/2163573a469f374efaa460b7e4a48121a7d3782f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JaidedAI/EasyOCR/compare/refs/tags/v1.6.2...v1.7.0

Changelog: https://github.com/JaidedAI/EasyOCR/releases/tag/v1.7.0
---
 pkgs/development/python-modules/easyocr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/easyocr/default.nix b/pkgs/development/python-modules/easyocr/default.nix
index d086ea7c643c..3d260f1f652f 100644
--- a/pkgs/development/python-modules/easyocr/default.nix
+++ b/pkgs/development/python-modules/easyocr/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "easyocr";
-  version = "1.6.2";
+  version = "1.7.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -28,12 +28,12 @@ buildPythonPackage rec {
     owner = "JaidedAI";
     repo = "EasyOCR";
     rev = "refs/tags/v${version}";
-    hash = "sha256-f+JBSnFMRvVlhRRiL1rJb7a0CNjZPuh6r8r3K1meQCk=";
+    hash = "sha256-01Exz55eTIO/xzdq/dzV+ELkU75hpxe/EbjIqLBA8h0=";
   };
 
   postPatch = ''
     substituteInPlace requirements.txt \
-      --replace "opencv-python-headless<=4.5.4.60" "" \
+      --replace "opencv-python-headless" "" \
       --replace "ninja" ""
   '';
 
