From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pytibber: 0.24.0 -> 0.25.2
Date: Fri, 09 Sep 2022 20:07:48 +0000
Message-ID: <190552.patch.31b907fdcbe1@nixpkgs.nixlore.dev>
In-Reply-To: <190552@nixpkgs.nixlore.dev>
References: <190552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190552/commits/31b907fdcbe163d56e8e83b67134ea77180697dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytibber/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytibber/default.nix b/pkgs/development/python-modules/pytibber/default.nix
index 8942d44e0ced..370510ff7d07 100644
--- a/pkgs/development/python-modules/pytibber/default.nix
+++ b/pkgs/development/python-modules/pytibber/default.nix
@@ -6,14 +6,13 @@
 , async-timeout
 , graphql-subscription-manager
 , python-dateutil
-, pytz
 , pytest-asyncio
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "pytibber";
-  version = "0.24.0";
+  version = "0.25.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -21,8 +20,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyTibber";
-    rev = version;
-    hash = "sha256-Ib9Rb6RkhUe4WDDHVLgaOYOleSFj7LFys6pW3WgxMQo=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-gR2AAI/ZQ7TX48QsTCwv8qZJOGb978nWLP2+cY9XcI8=";
   };
 
   propagatedBuildInputs = [
@@ -30,7 +29,6 @@ buildPythonPackage rec {
     async-timeout
     graphql-subscription-manager
     python-dateutil
-    pytz
   ];
 
   checkInputs = [
