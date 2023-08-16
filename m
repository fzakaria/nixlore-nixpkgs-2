From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.httpcore: 0.17.2 -> 0.17.3
Date: Wed, 16 Aug 2023 07:32:38 +0000
Message-ID: <249485.patch.870bf6bcd4bf@nixpkgs.nixlore.dev>
In-Reply-To: <249485@nixpkgs.nixlore.dev>
References: <249485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249485/commits/870bf6bcd4bf2652cc873010125a7cc704b56ebc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/encode/httpcore/compare/refs/tags/0.17.2...0.17.3

Changelog: https://github.com/encode/httpcore/releases/tag/0.17.3
---
 pkgs/development/python-modules/httpcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore/default.nix b/pkgs/development/python-modules/httpcore/default.nix
index 9f3905f55182..ac3f5fc4b2c3 100644
--- a/pkgs/development/python-modules/httpcore/default.nix
+++ b/pkgs/development/python-modules/httpcore/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "httpcore";
-  version = "0.17.2";
+  version = "0.17.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "encode";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-qAoORhzBbjXxgtzTqbAxWBxrohzfwDWm5mxxrgeXt48=";
+    hash = "sha256-ZNtJnlLNBM6dEk7GBW5yAcAE4+3Q4TISHlBEApiM7IY=";
   };
 
   propagatedBuildInputs = [
