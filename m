From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Fix typos
Date: Sat, 30 May 2020 12:22:38 +0000
Message-ID: <89213.patch.32da240a9991@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/32da240a9991a68840508112fc541428ab9a3f87
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datacache/default.nix         | 2 +-
 pkgs/development/python-modules/gffutils/default.nix          | 2 +-
 pkgs/development/python-modules/gtfparse/default.nix          | 2 +-
 pkgs/development/python-modules/memoized-property/default.nix | 2 +-
 pkgs/development/python-modules/pybedtools/default.nix        | 2 +-
 pkgs/development/python-modules/pyensembl/default.nix         | 2 +-
 pkgs/development/python-modules/scikit-plot/default.nix       | 2 +-
 pkgs/development/python-modules/serializable/default.nix      | 2 +-
 pkgs/development/python-modules/tinytimer/default.nix         | 2 +-
 pkgs/development/python-modules/typechecks/default.nix        | 2 +-
 10 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
index 39a190c81415..0ca14aa8424e 100644
--- a/pkgs/development/python-modules/datacache/default.nix
+++ b/pkgs/development/python-modules/datacache/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/openvax/datacache";
     description = "Helpers for transparently downloading datasets";
     license = licenses.asl20;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
index 5dc6536b0c52..c8d133f071ed 100644
--- a/pkgs/development/python-modules/gffutils/default.nix
+++ b/pkgs/development/python-modules/gffutils/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/daler/gffutils";
     description = "GFF and GTF file manipulation and interconversion http://daler.github.io/gffutils";
     license = licenses.mit;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/gtfparse/default.nix b/pkgs/development/python-modules/gtfparse/default.nix
index d0980bd0abd3..cb8cfc52f651 100644
--- a/pkgs/development/python-modules/gtfparse/default.nix
+++ b/pkgs/development/python-modules/gtfparse/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/openvax/gtfparse";
     description = " Parsing tools for GTF (gene transfer format) files ";
     license = licenses.asl20;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/memoized-property/default.nix b/pkgs/development/python-modules/memoized-property/default.nix
index e6fd3d71cbda..27ca72881554 100644
--- a/pkgs/development/python-modules/memoized-property/default.nix
+++ b/pkgs/development/python-modules/memoized-property/default.nix
@@ -16,6 +16,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/estebistec/python-memoized-property";
     description = "A simple python decorator for defining properties that only run their fget function once ";
     license = licenses.bsd3;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/pybedtools/default.nix b/pkgs/development/python-modules/pybedtools/default.nix
index 72cb7781a24f..47427d22018b 100644
--- a/pkgs/development/python-modules/pybedtools/default.nix
+++ b/pkgs/development/python-modules/pybedtools/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/daler/pybedtools";
     description = "Python wrapper -- and more -- for Aaron Quinlan's BEDTools (bioinformatics tools) http://daler.github.io/pybedtools";
     license = licenses.gpl2;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/pyensembl/default.nix b/pkgs/development/python-modules/pyensembl/default.nix
index c034a2952787..fb0ac550c679 100644
--- a/pkgs/development/python-modules/pyensembl/default.nix
+++ b/pkgs/development/python-modules/pyensembl/default.nix
@@ -19,6 +19,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/openvax/pyensembl";
     description = " Python interface to access reference genome features (such as genes, transcripts, and exons) from Ensembl ";
     license = licenses.asl20;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/scikit-plot/default.nix b/pkgs/development/python-modules/scikit-plot/default.nix
index 421de6b71cd5..116d1bbec045 100644
--- a/pkgs/development/python-modules/scikit-plot/default.nix
+++ b/pkgs/development/python-modules/scikit-plot/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/reiinakano/scikit-plot";
     description = "An intuitive library to add plotting functionality to scikit-learn objects. ";
     license = licenses.mit;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index cafd31d01d27..b27722a04b8a 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/iskandr/serializable";
     description = "Base class with serialization methods for user-defined Python objects";
     license = licenses.asl20;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/tinytimer/default.nix b/pkgs/development/python-modules/tinytimer/default.nix
index babd5f373b04..f25339f3c227 100644
--- a/pkgs/development/python-modules/tinytimer/default.nix
+++ b/pkgs/development/python-modules/tinytimer/default.nix
@@ -15,6 +15,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/iskandr/tinytimer";
     description = "Tiny Python benchmarking library";
     license = licenses.asl20;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
diff --git a/pkgs/development/python-modules/typechecks/default.nix b/pkgs/development/python-modules/typechecks/default.nix
index 2b1d9cc62861..eddda24e0192 100644
--- a/pkgs/development/python-modules/typechecks/default.nix
+++ b/pkgs/development/python-modules/typechecks/default.nix
@@ -15,6 +15,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/openvax/typechecks";
     description = "Helper functions for runtime type checking";
     license = licenses.asl20;
-    maintainer = maintainers.moritzs;
+    maintainers = [ maintainers.moritzs ];
   };
 }
