From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/81] pythonPackages.pytest-factoryboy: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:51 +0000
Message-ID: <115303.patch.2976f44ee0ee@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/2976f44ee0eea45f4431571b20c1da819e61ed20
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-factoryboy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
index e63b7329c965..b1d5f4efe20e 100644
--- a/pkgs/development/python-modules/pytest-factoryboy/default.nix
+++ b/pkgs/development/python-modules/pytest-factoryboy/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     pytestcov
   ];
 
-  pytestFlagsArray = [ "--ignore=docs" ];
+  disabledTestPaths = [ "docs" ];
   pythonImportsCheck = [ "pytest_factoryboy" ];
 
   meta = with lib; {
