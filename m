From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.aioairzone: 0.5.6 -> 0.6.0
Date: Wed, 17 May 2023 19:27:15 +0000
Message-ID: <232482.patch.89e46a596fd9@nixpkgs.nixlore.dev>
In-Reply-To: <232482@nixpkgs.nixlore.dev>
References: <232482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232482/commits/89e46a596fd965379cc871318f1a7908e7221e83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/aioairzone/compare/refs/tags/0.5.6...0.6.0

Changelog: https://github.com/Noltari/aioairzone/releases/tag/0.6.0
---
 pkgs/development/python-modules/aioairzone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone/default.nix b/pkgs/development/python-modules/aioairzone/default.nix
index e4b25d832bae..72eda2516ead 100644
--- a/pkgs/development/python-modules/aioairzone/default.nix
+++ b/pkgs/development/python-modules/aioairzone/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "aioairzone";
-  version = "0.5.6";
+  version = "0.6.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "Noltari";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-wT2MllcsWYC5F/3tVLK2RsUd3dzuKE2BkM5eJTZcJUs=";
+    hash = "sha256-/I8junJ6adU+qYwNCPTXni3QIOGy6QT+62lmGyU6opk=";
   };
 
   nativeBuildInputs = [
