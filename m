From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/79] pythonPackages.pytest-factoryboy: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:45 +0000
Message-ID: <115365.patch.ccf0d5f74f06@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/ccf0d5f74f06e53e1f6fe7002e6daebbff133b76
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
