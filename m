From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
Date: Mon, 25 Jul 2022 19:12:00 +0000
Message-ID: <182857.patch.e989d0cdd143@nixpkgs.nixlore.dev>
In-Reply-To: <182857@nixpkgs.nixlore.dev>
References: <182857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182857/commits/e989d0cdd1437f5e2050370ae0737f3a72c016b1
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-confluencebuilder/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix b/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
index 7b239e5ad130..9a8c65377b3d 100644
--- a/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     jinja2
   ];
 
-  # Something about the way the unit tests are structured in this project is causing them to fail
+  # Tests are disabled due to a circular dependency on Sphinx
   doCheck = false;
 
   pythonImportsCheck = [
