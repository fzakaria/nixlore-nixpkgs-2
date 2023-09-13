From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.dbus-fast: 2.2.0 -> 2.3.0
Date: Wed, 13 Sep 2023 21:10:11 +0000
Message-ID: <255022.patch.a9e6dbda91e1@nixpkgs.nixlore.dev>
In-Reply-To: <255022@nixpkgs.nixlore.dev>
References: <255022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255022/commits/a9e6dbda91e1398d1ac50f8c20e4f90563ffcbd4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/refs/tags/v2.2.0...2.3.0

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.3.0
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index c956c4acb1e2..56603764664c 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "2.2.0";
+  version = "2.3.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-47Z8szHVBz8Sx7g+WiKfLzg3MIFTyMjPLDlgGfPb//U=";
+    hash = "sha256-XipjatbigypuB5z/zvROlLyaPnwLQ+gmdQGxKavprLI=";
   };
 
   # The project can build both an optimized cython version and an unoptimized
