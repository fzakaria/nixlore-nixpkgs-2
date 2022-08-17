From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.hahomematic: 2022.8.8 -> 2022.8.9
Date: Wed, 17 Aug 2022 20:53:46 +0000
Message-ID: <187168.patch.42ca2379ba38@nixpkgs.nixlore.dev>
In-Reply-To: <187168@nixpkgs.nixlore.dev>
References: <187168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187168/commits/42ca2379ba38a09bd740ae2fad7d95d32b907c35
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index fac21f83d565..394fcc53e369 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2022.8.8";
+  version = "2022.8.9";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-H5XGidHvFF75uuDoUHyN5N81M+F2m47vUYwtHSCM8W0=";
+    sha256 = "sha256-tiCSemX68Bfe3+E+xMhHKfMH8ZW5ffE89vv66Vmvju4=";
   };
 
   propagatedBuildInputs = [
