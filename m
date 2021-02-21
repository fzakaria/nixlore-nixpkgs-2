From: "Elliott Villars" <elliottvillars@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypothesis: 5.30.0 -> 6.3.0
Date: Sun, 21 Feb 2021 04:24:15 +0000
Message-ID: <113867.patch.d002b9fdee10@nixpkgs.nixlore.dev>
In-Reply-To: <113867@nixpkgs.nixlore.dev>
References: <113867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113867/commits/d002b9fdee10d5ea407ad221a28c760aadc3c219
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Elliott Villars <elliottvillars@gmail.com>
---
 pkgs/development/python-modules/hypothesis/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index dac4ca43fc91..9b03edefc501 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   # pytz fake_factory django numpy pytest
   # If you need these, you can just add them to your environment.
 
-  version = "5.30.0";
+  version = "6.3.0";
   pname = "hypothesis";
 
   # Use github tarballs that includes tests
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "HypothesisWorks";
     repo = "hypothesis-python";
     rev = "hypothesis-python-${version}";
-    sha256 = "0fmc4jfaksr285fjhp18ibj2rr8cxmbd0pwx370r5wf8jnhm6jb3";
+    sha256 = "0zirqmis0i89gn07r9xg7z9lamgcx4199a5mz2d8x0xlw6c63ryb";
   };
 
   postUnpack = "sourceRoot=$sourceRoot/hypothesis-python";
@@ -41,5 +41,6 @@ buildPythonPackage rec {
     description = "A Python library for property based testing";
     homepage = "https://github.com/HypothesisWorks/hypothesis";
     license = licenses.mpl20;
+    maintainers = with maintainers; [ elliottvillars ];
   };
 }
