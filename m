From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python310Packages.ossfs: 2023.1.0 -> 2023.3.0
Date: Tue, 14 Mar 2023 08:50:19 +0000
Message-ID: <221132.patch.085b06f4aa23@nixpkgs.nixlore.dev>
In-Reply-To: <221132@nixpkgs.nixlore.dev>
References: <221132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221132/commits/085b06f4aa23b1cfb829eed35ff95c65f06cc729
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fsspec/ossfs/releases/tag/2023.3.0
---
 pkgs/development/python-modules/ossfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ossfs/default.nix b/pkgs/development/python-modules/ossfs/default.nix
index f78ed6dd5adf..f149920afb7a 100644
--- a/pkgs/development/python-modules/ossfs/default.nix
+++ b/pkgs/development/python-modules/ossfs/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "ossfs";
-  version = "2023.1.0";
+  version = "2023.3.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "fsspec";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-5mz1OC+6kDpiLNsMwOp+bdqY2eozMpAekS6h34QiOdo=";
+    hash = "sha256-E+SVH4MUTHHhvopEydiPKTmzazHm6mzjEWd2zp4XGvs=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
