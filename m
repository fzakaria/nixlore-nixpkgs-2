From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.bqplot: 0.12.36 -> 0.12.39
Date: Sun, 28 May 2023 01:42:00 +0000
Message-ID: <234536.patch.ddb2e1f8e5ca@nixpkgs.nixlore.dev>
In-Reply-To: <234536@nixpkgs.nixlore.dev>
References: <234536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234536/commits/ddb2e1f8e5ca65b30c791aa41eeac2cd22fc8a09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bqplot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
index 967b0a15fcf6..074c75fffb7a 100644
--- a/pkgs/development/python-modules/bqplot/default.nix
+++ b/pkgs/development/python-modules/bqplot/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "bqplot";
-  version = "0.12.36";
+  version = "0.12.39";
 
   format = "pyproject";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-alU+Vf28xPYuBWeb10slSdHvvkPhIK07C8sDplx5Ia8=";
+    hash = "sha256-FNjeb5pNGUW76mwTIOpNHJMlb3JoN3T24AINzFefPdI=";
   };
 
   nativeBuildInputs = [
