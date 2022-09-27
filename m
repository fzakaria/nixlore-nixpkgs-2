From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mizani: 0.7.4 -> 0.8.0
Date: Tue, 27 Sep 2022 02:10:06 +0000
Message-ID: <193130.patch.63c8acb0fa5c@nixpkgs.nixlore.dev>
In-Reply-To: <193130@nixpkgs.nixlore.dev>
References: <193130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193130/commits/63c8acb0fa5cdd4dad5c27c2f12894e069140f73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mizani/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 8cd4eb98330b..de0606ce913b 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "mizani";
-  version = "0.7.4";
+  version = "0.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-oqbo/aQ5L1nQO8BvXH6/8PBPiWcv2m/LUjwow8+J90w=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MgF+w4guxx9wBNDjMXMYFWfKr7Mwjadcpg5JzSbgm1Y=";
   };
 
   propagatedBuildInputs = [
