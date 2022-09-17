From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.immutables: 0.18 -> 0.19
Date: Sat, 17 Sep 2022 03:27:59 +0000
Message-ID: <191601.patch.5b43c0dcd8e5@nixpkgs.nixlore.dev>
In-Reply-To: <191601@nixpkgs.nixlore.dev>
References: <191601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191601/commits/5b43c0dcd8e515b97f9579b553461496fab77523
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/immutables/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/immutables/default.nix b/pkgs/development/python-modules/immutables/default.nix
index 34a48ed2a1f6..30646e28ca98 100644
--- a/pkgs/development/python-modules/immutables/default.nix
+++ b/pkgs/development/python-modules/immutables/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "immutables";
-  version = "0.18";
+  version = "0.19";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,8 +17,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "MagicStack";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-lXCoPTcpTOv9K0xCVjbrP3qlzP9tfk/e3Rk3oOmbS/Y=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yW+pmAryBp6bvjolN91ACDkk5zxvKfu4nRLQSy71kqs=";
   };
 
   propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
