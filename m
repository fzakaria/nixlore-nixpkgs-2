From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.openpyxl: update meta
Date: Tue, 28 Mar 2023 22:07:15 +0000
Message-ID: <223644.patch.938942a8060e@nixpkgs.nixlore.dev>
In-Reply-To: <223644@nixpkgs.nixlore.dev>
References: <223644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223644/commits/938942a8060eb19c6f065f21bfa34d81d3f86499
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openpyxl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index 04a9b4cde34e..6d5dab3ecff7 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -33,11 +33,11 @@ buildPythonPackage rec {
   # https://bitbucket.org/openpyxl/openpyxl/issues/610
   doCheck = false;
 
-  meta = {
+  meta = with lib; {
     description = "A Python library to read/write Excel 2007 xlsx/xlsm files";
     homepage = "https://openpyxl.readthedocs.org";
     changelog = "https://foss.heptapod.net/openpyxl/openpyxl/-/blob/${version}/doc/changes.rst";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lihop ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ lihop ];
   };
 }
