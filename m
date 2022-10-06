From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python310Packages.dbus-fast: 1.28.0 -> 1.29.0
Date: Thu, 06 Oct 2022 06:26:28 +0000
Message-ID: <194711.patch.ef8b8ff346b4@nixpkgs.nixlore.dev>
In-Reply-To: <194711@nixpkgs.nixlore.dev>
References: <194711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194711/commits/ef8b8ff346b436d15c58e8c8b77d73c7aa0de8ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index fe22bd10d4cb..8bc8c4b05746 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "1.28.0";
+  version = "1.29.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-XfWfAyyeAMbeS4ExHTlp8V51d6tqRp2TMkuykE7gVJQ=";
+    hash = "sha256-qoe9uaCOZyHNHBHb9PpmumJtE+FSNAympcrZ8Jem7M4=";
   };
 
   nativeBuildInputs = [
