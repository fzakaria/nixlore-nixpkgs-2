From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.aioblescan: 0.2.13 -> 0.2.14
Date: Sun, 08 Jan 2023 09:06:55 +0000
Message-ID: <209648.patch.681b13bfccc2@nixpkgs.nixlore.dev>
In-Reply-To: <209648@nixpkgs.nixlore.dev>
References: <209648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209648/commits/681b13bfccc2440a2c2dd169bea0041c6d7ecb35
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frawau/aioblescan/compare/refs/tags/0.2.13...0.2.14

Changelog: https://github.com/frawau/aioblescan/releases/tag/0.2.14
---
 pkgs/development/python-modules/aioblescan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioblescan/default.nix b/pkgs/development/python-modules/aioblescan/default.nix
index 473b4a526e51..62cec7b2d031 100644
--- a/pkgs/development/python-modules/aioblescan/default.nix
+++ b/pkgs/development/python-modules/aioblescan/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "aioblescan";
-  version = "0.2.13";
+  version = "0.2.14";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "frawau";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-n1FiBsuVpVJrIq6+kuMNugpEaUOFQ/Gk/QU7Hry4YrU=";
+    hash = "sha256-JeA9jX566OSRiejdnlifbcNGm0J0C+xzA6zXDUyZ6jc=";
   };
 
   checkInputs = [
