From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.mkdocs-jupyter: add changelog to meta
Date: Thu, 30 Mar 2023 10:25:34 +0000
Message-ID: <223896.patch.1fb7326f59b9@nixpkgs.nixlore.dev>
In-Reply-To: <223896@nixpkgs.nixlore.dev>
References: <223896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223896/commits/1fb7326f59b92e21013c31dd9a3ae034dec88be0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-jupyter/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-jupyter/default.nix b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
index e285ed008312..d187280d3a92 100644
--- a/pkgs/development/python-modules/mkdocs-jupyter/default.nix
+++ b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
@@ -36,16 +36,19 @@ buildPythonPackage rec {
     ipykernel
   ];
 
-  pythonImportsCheck = [ "mkdocs_jupyter" ];
-
   nativeCheckInputs = [
     pytest-cov
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "mkdocs_jupyter"
+  ];
+
   meta = with lib; {
     description = "Use Jupyter Notebook in mkdocs";
     homepage = "https://github.com/danielfrg/mkdocs-jupyter";
+    changelog = "https://github.com/danielfrg/mkdocs-jupyter/blob/${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ net-mist ];
   };
