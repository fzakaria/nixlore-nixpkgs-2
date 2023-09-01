From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyhepmc: add changelog to meta
Date: Fri, 01 Sep 2023 03:47:18 +0000
Message-ID: <252684.patch.a6d40084501b@nixpkgs.nixlore.dev>
In-Reply-To: <252684@nixpkgs.nixlore.dev>
References: <252684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252684/commits/a6d40084501b898847028937aefbfb5129795c31
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhepmc/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyhepmc/default.nix b/pkgs/development/python-modules/pyhepmc/default.nix
index 966c4ceaf8851..c9acc09b73504 100644
--- a/pkgs/development/python-modules/pyhepmc/default.nix
+++ b/pkgs/development/python-modules/pyhepmc/default.nix
@@ -55,11 +55,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyhepmc" ];
 
-  meta = {
+  meta = with lib; {
     description = "Easy-to-use Python bindings for HepMC3";
     homepage = "https://github.com/scikit-hep/pyhepmc";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ veprbl ];
+    changelog = "https://github.com/scikit-hep/pyhepmc/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ veprbl ];
   };
 }
 
