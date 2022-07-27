From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.dparse2: Enable more tests
Date: Wed, 27 Jul 2022 09:50:01 +0000
Message-ID: <183086.patch.6412c5841ef6@nixpkgs.nixlore.dev>
In-Reply-To: <183086@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086/commits/6412c5841ef6a8b229201a6044184501ab915647
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dparse2/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/dparse2/default.nix b/pkgs/development/python-modules/dparse2/default.nix
index d3b61574cf8a..48967c1fbd2b 100644
--- a/pkgs/development/python-modules/dparse2/default.nix
+++ b/pkgs/development/python-modules/dparse2/default.nix
@@ -32,11 +32,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # Requries pipenv
-    "tests/test_parse.py"
-  ];
-
   pythonImportsCheck = [
     "dparse2"
   ];
