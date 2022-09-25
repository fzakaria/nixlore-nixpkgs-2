From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.shellingham: 1.4.0 -> 1.5.0
Date: Sun, 25 Sep 2022 21:47:58 +0000
Message-ID: <192957.patch.4e56dae5a04a@nixpkgs.nixlore.dev>
In-Reply-To: <192957@nixpkgs.nixlore.dev>
References: <192957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192957/commits/4e56dae5a04ab1c81fd5e3089b71b65cfe9a0045
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shellingham/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shellingham/default.nix b/pkgs/development/python-modules/shellingham/default.nix
index 1d1a1fc46bdd..4fed8c908129 100644
--- a/pkgs/development/python-modules/shellingham/default.nix
+++ b/pkgs/development/python-modules/shellingham/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "shellingham";
-  version = "1.4.0";
+  version = "1.5.0";
   format = "pyproject";
   disabled = pythonOlder "3.4";
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "sarugaku";
     repo = pname;
     rev = version;
-    sha256 = "0f686ym3ywjffis5jfqkhsshjgii64060hajysczflhffrjn9jcp";
+    sha256 = "sha256-CIO5mBFph+5cO7U4NRjMRtQCTbopJDEGlAGBkxjieFw=";
   };
 
   checkInputs = [
