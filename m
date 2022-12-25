From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python310Packages.bleak-retry-connector: 2.11.0 -> 2.12.0
Date: Sun, 25 Dec 2022 15:53:45 +0000
Message-ID: <207699.patch.6e15d9d65c5b@nixpkgs.nixlore.dev>
In-Reply-To: <207699@nixpkgs.nixlore.dev>
References: <207699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207699/commits/6e15d9d65c5ba2d758e32c21f362d1d5b42d813c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bleak-retry-connector/compare/refs/tags/v2.11.0...2.12.0

Changelog: https://github.com/bluetooth-devices/bleak-retry-connector/blob/v2.12.0/CHANGELOG.md
---
 .../python-modules/bleak-retry-connector/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index c9ef99de035b..c0bf3dd4b225 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "bleak-retry-connector";
-  version = "2.11.0";
+  version = "2.12.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-4eCxqLbeKycqk2zUY5ve7wBYwLOuL4QvLyNzHEigBeQ=";
+    hash = "sha256-wgvo5UbVjF+7JAQ63BDMFB1fBjBMJy/9A5101+/cxy4=";
   };
 
   postPatch = ''
