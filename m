From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.pandas: 2.0.0 -> 2.0.1
Date: Tue, 23 May 2023 15:45:32 +0000
Message-ID: <233636.patch.c2c6cd947213@nixpkgs.nixlore.dev>
In-Reply-To: <233636@nixpkgs.nixlore.dev>
References: <233636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233636/commits/c2c6cd947213d079aeb4a4da56933688c3208aad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index f8d8192b692d..a982ea745783 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -61,14 +61,14 @@
 
 buildPythonPackage rec {
   pname = "pandas";
-  version = "2.0.0";
+  version = "2.0.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zal4nmG0RGPBxP4X73Vd53vNE7CboxyUDSDxk9Y6Xcg=";
+    hash = "sha256-GbjlJw2jK0Hr8S8OcWXvpwJEkulRP7RvtjHFAirlcJ0=";
   };
 
   nativeBuildInputs = [
