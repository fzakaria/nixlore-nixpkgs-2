From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.dbus-fast: 2.4.0 -> 2.5.0
Date: Wed, 13 Sep 2023 21:10:13 +0000
Message-ID: <255022.patch.58389446fdef@nixpkgs.nixlore.dev>
In-Reply-To: <255022@nixpkgs.nixlore.dev>
References: <255022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255022/commits/58389446fdeff3d4e73dcbc9a0f72f5bec010fa9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/refs/tags/v2.4.0...2.5.0

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.5.0
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 166eaa82690c..7216eb78e689 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "2.4.0";
+  version = "2.5.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-gZUJpwhUK/A0IAQPeJB1Rcsve6N6TkBzTEKuCP+1L6w=";
+    hash = "sha256-eSG1jK1bAl0RhxKrOWm5L+D+3bYQo9ytyVWVNnBEb5U=";
   };
 
   # The project can build both an optimized cython version and an unoptimized
