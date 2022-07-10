From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dvc-data: 0.0.18 -> 0.0.20
Date: Sun, 10 Jul 2022 11:10:12 +0000
Message-ID: <180978.patch.e39886ebd646@nixpkgs.nixlore.dev>
In-Reply-To: <180978@nixpkgs.nixlore.dev>
References: <180978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180978/commits/e39886ebd646ea1f1106950c5cf97ca58c09d28d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-data/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-data/default.nix b/pkgs/development/python-modules/dvc-data/default.nix
index 676eea8b3cd4..7b950fc5acc0 100644
--- a/pkgs/development/python-modules/dvc-data/default.nix
+++ b/pkgs/development/python-modules/dvc-data/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "dvc-data";
-  version = "0.0.18";
+  version = "0.0.20";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iterative";
     repo = pname;
-    rev = version;
-    hash = "sha256-jS+96LjHJyhkCREjMhhlWOlvRBhjiKmfNtEcBVS+YCU=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-6sM0sFcirGHIbfqBetQ8L8Q7FDR6PIy5FTzgwhxewtE=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
