From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.dbus-fast: 2.5.0 -> 2.6.0
Date: Wed, 13 Sep 2023 21:10:14 +0000
Message-ID: <255022.patch.1c031e25f622@nixpkgs.nixlore.dev>
In-Reply-To: <255022@nixpkgs.nixlore.dev>
References: <255022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255022/commits/1c031e25f62209ce738ded0c2c3be9e7fbfbcc60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/refs/tags/v2.5.0...2.6.0

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/releases/tag/v2.6.0
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 7216eb78e689..f5c89b56e2e0 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "2.5.0";
+  version = "2.6.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-eSG1jK1bAl0RhxKrOWm5L+D+3bYQo9ytyVWVNnBEb5U=";
+    hash = "sha256-zOrPFLrwW9kWE/IypFU1r/DK2qZBEezT7E7BgsXoZqI=";
   };
 
   # The project can build both an optimized cython version and an unoptimized
