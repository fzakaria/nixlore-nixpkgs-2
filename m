From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python310Packages.dbus-fast: 1.24.0 -> 1.25.0
Date: Thu, 06 Oct 2022 06:26:24 +0000
Message-ID: <194711.patch.c7a1a2b7f757@nixpkgs.nixlore.dev>
In-Reply-To: <194711@nixpkgs.nixlore.dev>
References: <194711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194711/commits/c7a1a2b7f7571889f38bd64d605a23b69171d672
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index dc19116fc5ef..cde9cdfc0d02 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "1.24.0";
+  version = "1.25.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-2bQwq5qjvtM+HTIJpEzH+Xaq42LTixqnX/zRRZV9lgA=";
+    hash = "sha256-bXwH0x+Idqih33qbZUunKOmJdH4MP39z3Utzfumx3mc=";
   };
 
   nativeBuildInputs = [
