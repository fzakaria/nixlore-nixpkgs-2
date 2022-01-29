From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/66] python39Packages.cffsubr: add pythonImportsCheck, maintainer
Date: Sat, 29 Jan 2022 00:57:33 +0000
Message-ID: <157215.patch.764a467e55ee@nixpkgs.nixlore.dev>
In-Reply-To: <157215@nixpkgs.nixlore.dev>
References: <157215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157215/commits/764a467e55eedf16d88e009e2710bc9b53dae098
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cffsubr/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cffsubr/default.nix b/pkgs/development/python-modules/cffsubr/default.nix
index b833304a326c..0c7e6849b3f1 100644
--- a/pkgs/development/python-modules/cffsubr/default.nix
+++ b/pkgs/development/python-modules/cffsubr/default.nix
@@ -29,9 +29,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "cffsubr" ];
+
   meta = with lib; {
     description = "Standalone CFF subroutinizer based on AFDKO tx";
     homepage = "https://github.com/adobe-type-tools/cffsubr";
     license = licenses.asl20;
+    maintainers = with maintainers; [ jtojnar ];
   };
 }
