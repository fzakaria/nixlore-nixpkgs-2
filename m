From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.in-n-out: 0.1.6 -> 0.1.7
Date: Mon, 27 Feb 2023 23:51:06 +0000
Message-ID: <218711.patch.5a96c1e3e060@nixpkgs.nixlore.dev>
In-Reply-To: <218711@nixpkgs.nixlore.dev>
References: <218711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218711/commits/5a96c1e3e060e8766efb82726d417ebdb2852fbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyapp-kit/in-n-out/blob/v0.1.7/CHANGELOG.md
---
 pkgs/development/python-modules/in-n-out/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/in-n-out/default.nix b/pkgs/development/python-modules/in-n-out/default.nix
index cbec40b634c7..f431ced8efe3 100644
--- a/pkgs/development/python-modules/in-n-out/default.nix
+++ b/pkgs/development/python-modules/in-n-out/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "in-n-out";
-  version = "0.1.6";
+  version = "0.1.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-PuzjidORMFVlmFZbmnu9O92FoiuXrC8NNRyjwdodriY=";
+    hash = "sha256-g4Dw0ejB6BxcMpRZGgxNDeAyuY93UROVsIrAwv6vSqY=";
   };
 
   nativeBuildInputs = [
