From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-htmlhelp: actually provide a useful description
Date: Tue, 25 Jan 2022 14:42:43 +0000
Message-ID: <156715.patch.d5e4c3129825@nixpkgs.nixlore.dev>
In-Reply-To: <156715@nixpkgs.nixlore.dev>
References: <156715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156715/commits/d5e4c3129825c848c2dd525bc03dd1ca804dcbb5
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description did not actually provide any useful information.
The new description is from the GitHub README: https://github.com/sphinx-doc/sphinxcontrib-htmlhelp.
---
 .../python-modules/sphinxcontrib-htmlhelp/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
index 4efdb2633f28..51084adf6ed6 100644
--- a/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "sphinxcontrib-htmlhelp is a sphinx extension which ...";
+    description = "Sphinx extension which renders HTML help files";
     homepage = "http://sphinx-doc.org/";
     license = licenses.bsd0;
   };
