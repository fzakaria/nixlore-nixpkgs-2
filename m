From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.awacs: 2.2.0 -> 2.3.0
Date: Sun, 18 Dec 2022 08:03:42 +0000
Message-ID: <206669.patch.1c872e198a3d@nixpkgs.nixlore.dev>
In-Reply-To: <206669@nixpkgs.nixlore.dev>
References: <206669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206669/commits/1c872e198a3d4411e016087111468e8eff883f29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awacs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awacs/default.nix b/pkgs/development/python-modules/awacs/default.nix
index 38ca2a11563c..666e31cc6fdf 100644
--- a/pkgs/development/python-modules/awacs/default.nix
+++ b/pkgs/development/python-modules/awacs/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "awacs";
-  version = "2.2.0";
+  version = "2.3.0";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zWRQHxjHogmSKSqnvQLJCdoilkOlJ07p00lN+U46WkU=";
+    hash = "sha256-0tizZWcHe1qbLxpXS/IngExaFFUHZyXXlksWcNL/vEw=";
   };
 
   propagatedBuildInputs = lib.lists.optionals (pythonOlder "3.8") [
