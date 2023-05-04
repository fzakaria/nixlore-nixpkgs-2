From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django_4: 4.1.7 -> 4.1.9
Date: Thu, 04 May 2023 20:43:43 +0000
Message-ID: <229968.patch.5f7b053dd834@nixpkgs.nixlore.dev>
In-Reply-To: <229968@nixpkgs.nixlore.dev>
References: <229968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229968/commits/5f7b053dd8345791fbd1a5fe934818da43087b5a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.djangoproject.com/weblog/2023/may/03/security-releases/

https://docs.djangoproject.com/en/4.1/releases/4.1.8/
https://docs.djangoproject.com/en/4.1/releases/4.1.9/

Fixes: CVE-2023-31047
---
 pkgs/development/python-modules/django/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
index f8defa57242b..66382c002879 100644
--- a/pkgs/development/python-modules/django/4.nix
+++ b/pkgs/development/python-modules/django/4.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage rec {
   pname = "Django";
-  version = "4.1.7";
+  version = "4.1.9";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RPcUuBxfGQ2dLdrQGlMv5QL6AcTLj68dCB9CZO0V3Ng=";
+    hash = "sha256-6fB0qEkwZiEEhxv86lXDwYDFCgpHc524JDXermy68DI=";
   };
 
   patches = [
