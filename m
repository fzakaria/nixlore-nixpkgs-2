From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python310Packages.starlette: 0.21.0 -> 0.22.0
Date: Sat, 01 Oct 2022 15:10:43 +0000
Message-ID: <193923.patch.199924df251b@nixpkgs.nixlore.dev>
In-Reply-To: <193923@nixpkgs.nixlore.dev>
References: <193923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193923/commits/199924df251bb167b37d5cefce061704944e80e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/encode/starlette/compare/refs/tags/0.21.0...0.22.0

Changelog: https://github.com/encode/starlette/releases/tag/0.22.0
---
 pkgs/development/python-modules/starlette/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index bcbc0ae059a5..fd8ef56864cb 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "starlette";
-  version = "0.21.0";
+  version = "0.22.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "encode";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-wZtlKCD7eE4sCKfhFgWXywACAes8uo4HXkicJAMcgqk=";
+    hash = "sha256-vyGLNQMCWu3zGFF7jRuozVLCqwR1zWBWuYTIDRBncHk=";
   };
 
   nativeBuildInputs = [
