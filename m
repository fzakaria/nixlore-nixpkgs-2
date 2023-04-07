From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.slowapi: 0.1.7 -> 0.1.8
Date: Fri, 07 Apr 2023 19:44:46 +0000
Message-ID: <225208.patch.056d45c3207b@nixpkgs.nixlore.dev>
In-Reply-To: <225208@nixpkgs.nixlore.dev>
References: <225208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225208/commits/056d45c3207bd5cbc7dee87782530ffabadad409
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/laurentS/slowapi/compare/refs/tags/v0.1.7...v0.1.8

Changelog: https://github.com/laurentS/slowapi/blob/v0.1.8/CHANGELOG.md
---
 pkgs/development/python-modules/slowapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slowapi/default.nix b/pkgs/development/python-modules/slowapi/default.nix
index 8d6131c811b8..dfa583bc0d3b 100644
--- a/pkgs/development/python-modules/slowapi/default.nix
+++ b/pkgs/development/python-modules/slowapi/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "slowapi";
-  version = "0.1.7";
+  version = "0.1.8";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "laurentS";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-IAB7JW8iVb5M610GVK0POXlSiya22KzNgr26BNvPC4Q=";
+    hash = "sha256-xgHz8b95SXf/GwzKPfQ/RHbUNJfCx6+7a2HB8+6hjsw=";
   };
 
   pythonRelaxDeps = [
