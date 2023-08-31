From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pysnooz: 0.8.5 -> 0.8.6
Date: Thu, 31 Aug 2023 07:34:01 +0000
Message-ID: <252510.patch.86e6a0b7cc2e@nixpkgs.nixlore.dev>
In-Reply-To: <252510@nixpkgs.nixlore.dev>
References: <252510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252510/commits/86e6a0b7cc2ecb14f7dd940062482fb12132f02b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AustinBrunkhorst/pysnooz/compare/refs/tags/v0.8.5...v0.8.6

Changelog: https://github.com/AustinBrunkhorst/pysnooz/blob/v0.8.6/CHANGELOG.md
---
 pkgs/development/python-modules/pysnooz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnooz/default.nix b/pkgs/development/python-modules/pysnooz/default.nix
index 8d4adbb86d13c..dd8d6ea4fcdef 100644
--- a/pkgs/development/python-modules/pysnooz/default.nix
+++ b/pkgs/development/python-modules/pysnooz/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pysnooz";
-  version = "0.8.5";
+  version = "0.8.6";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "AustinBrunkhorst";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-X7RjI4KytJI9raHAJHLygV3J4zHKuHk8Kq+3JfktPeg=";
+    hash = "sha256-hJwIObiuFEAVhgZXYB9VCeAlewBBnk0oMkP83MUCpyU=";
   };
 
   postPatch = ''
