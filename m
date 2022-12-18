From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.bluetooth-adapters: 0.13.0 -> 0.14.0
Date: Sun, 18 Dec 2022 09:37:05 +0000
Message-ID: <206683.patch.b561e9531bbc@nixpkgs.nixlore.dev>
In-Reply-To: <206683@nixpkgs.nixlore.dev>
References: <206683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206683/commits/b561e9531bbc96ab7eb2e1fd8b7ff784fa95d62c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bluetooth-adapters/compare/refs/tags/v0.13.0...0.14.0

Changelog: https://github.com/bluetooth-devices/bluetooth-adapters/blob/v0.14.0/CHANGELOG.md
---
 .../development/python-modules/bluetooth-adapters/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bluetooth-adapters/default.nix b/pkgs/development/python-modules/bluetooth-adapters/default.nix
index eff0823ef2aa..18faa55de1f8 100644
--- a/pkgs/development/python-modules/bluetooth-adapters/default.nix
+++ b/pkgs/development/python-modules/bluetooth-adapters/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "bluetooth-adapters";
-  version = "0.13.0";
+  version = "0.14.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-NNbX7fKs1Lr/DAU5DpOa3yoIQ6Ki+niAB2CFK7+o47Y=";
+    hash = "sha256-iFJQexjL7iDO78katCPafRC6F+TSQmwlUh6J9Zx0hCs=";
   };
 
   postPatch = ''
