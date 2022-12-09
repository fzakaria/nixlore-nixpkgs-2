From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.dbus-fast: 1.79.0 -> 1.80.0
Date: Fri, 09 Dec 2022 08:47:42 +0000
Message-ID: <205259.patch.d985ea6deae9@nixpkgs.nixlore.dev>
In-Reply-To: <205259@nixpkgs.nixlore.dev>
References: <205259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205259/commits/d985ea6deae93a8c13876417ab3c06d9da6c888f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/v1.79.0...1.80.0

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v1.80.0
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 29d4550eb12e..2b5ab21c4eac 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "1.79.0";
+  version = "1.80.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-UoEj2xglVEyWYY4OIibJfNik+EGXlQvluKwhRmmIw6U=";
+    hash = "sha256-TeOS4tfJmEQnbHkoRueyTmmIAw2De9w6gWjzD1hlwVI=";
   };
 
   nativeBuildInputs = [
