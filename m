From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] staticjinja: 1.0.1 -> 2.1.0
Date: Sat, 12 Jun 2021 16:30:37 +0000
Message-ID: <126690.patch.4711b3fa89b7@nixpkgs.nixlore.dev>
In-Reply-To: <126690@nixpkgs.nixlore.dev>
References: <126690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126690/commits/4711b3fa89b72224d46fb5b348b921386f1b27a5
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/staticjinja/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
index 90ba99fe0ac8..7bf28eee8329 100644
--- a/pkgs/development/python-modules/staticjinja/default.nix
+++ b/pkgs/development/python-modules/staticjinja/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "staticjinja";
-  version = "2.0.1";
+  version = "2.1.0";
   format = "pyproject";
 
   # No tests in pypi
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "staticjinja";
     repo = pname;
     rev = version;
-    sha256 = "sha256-sGon3+So4EuVRTUqcP9omfJ91wBzJSm7CSkuefX3S+8=";
+    sha256 = "sha256-VKsDvWEurBdckWbPG5hQLK3dzdM7XVbrp23fR5wp1xk=";
   };
 
   nativeBuildInputs = [
