From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fixing meta.description
Date: Mon, 24 Oct 2022 13:41:51 +0000
Message-ID: <197551.patch.f267af423f8a@nixpkgs.nixlore.dev>
In-Reply-To: <197551@nixpkgs.nixlore.dev>
References: <197551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197551/commits/f267af423f8a8eb5472f99c82708fc88eda1c160
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testbook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
index 5388d42d4a1d..6c13af52bed3 100644
--- a/pkgs/development/python-modules/testbook/default.nix
+++ b/pkgs/development/python-modules/testbook/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   checkPhase = "pytest";
 
   meta = with lib; {
-    description = "testbook is a unit testing framework extension for testing code in Jupyter Notebooks.";
+    description = "A unit testing framework extension for testing code in Jupyter Notebooks";
     homepage = "https://testbook.readthedocs.io/";
     license = with licenses; [bsd3];
     maintainers = with maintainers; [djacu];
