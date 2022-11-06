From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.plugwise: 0.25.6 -> 0.25.7
Date: Sun, 06 Nov 2022 12:38:35 +0000
Message-ID: <199850.patch.5e8c2439cd3f@nixpkgs.nixlore.dev>
In-Reply-To: <199850@nixpkgs.nixlore.dev>
References: <199850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199850/commits/5e8c2439cd3f7721772aab63bd2f62845673e7bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plugwise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
index 55874b166546..e7f0bb85cec4 100644
--- a/pkgs/development/python-modules/plugwise/default.nix
+++ b/pkgs/development/python-modules/plugwise/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "plugwise";
-  version = "0.25.6";
+  version = "0.25.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = pname;
     repo = "python-plugwise";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-n7+cEJC/RIbA4e5b19HncFOhzWhUZ8etxYsiER7zd8E=";
+    sha256 = "sha256-DLRTyGoH6yTdEOY2qQcP63K1l2tNTz0EO4DBAGYYoO8=";
   };
 
   propagatedBuildInputs = [
