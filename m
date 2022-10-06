From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.dbus-fast: 1.26.0 -> 1.27.0
Date: Thu, 06 Oct 2022 06:26:26 +0000
Message-ID: <194711.patch.556fd537abac@nixpkgs.nixlore.dev>
In-Reply-To: <194711@nixpkgs.nixlore.dev>
References: <194711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194711/commits/556fd537abacd5e7a3709b01bb60df3d2b97d639
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 50de44f61c2c..5dd8c6fdb504 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "1.26.0";
+  version = "1.27.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-fGVAcyqBt1Y6XvKMcf6ooAFZP2Acykq7hy/xwW62LHA=";
+    hash = "sha256-esAJt7ej4cyeM3aKgwVCWICVd83cNWAKj6T6ARThA2o=";
   };
 
   nativeBuildInputs = [
