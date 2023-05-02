From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.python-roborock: 0.8.3 -> 0.9.0
Date: Tue, 02 May 2023 18:17:50 +0000
Message-ID: <229513.patch.8133b85849bd@nixpkgs.nixlore.dev>
In-Reply-To: <229513@nixpkgs.nixlore.dev>
References: <229513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229513/commits/8133b85849bd54bcc9b12b71d066c471a9e147f3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v0.8.3...v0.9.0

Changelog: https://github.com/humbertogontijo/python-roborock/blob/0.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 4ca120090ea3..3a5e71847867 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -3,6 +3,7 @@
 , async-timeout
 , buildPythonPackage
 , click
+, construct
 , dacite
 , fetchFromGitHub
 , paho-mqtt
@@ -15,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "0.8.3";
+  version = "0.9.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +25,7 @@ buildPythonPackage rec {
     owner = "humbertogontijo";
     repo = "python-roborock";
     rev = "refs/tags/v${version}";
-    hash = "sha256-O7MjxCQ4JwFFC2ibdU8hCPhFPQhV5/LsmDO6vRdyYL0=";
+    hash = "sha256-w3UpbkBBSPcz3872HDp8MduAIgn0+8R+0C0pGU6fDJM=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     aiohttp
     async-timeout
     click
+    construct
     dacite
     paho-mqtt
     pycryptodome
