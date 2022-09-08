From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.smart-open: 6.0.0 -> 6.1.0
Date: Thu, 08 Sep 2022 13:33:42 +0000
Message-ID: <190336.patch.7c1ed5e69e4b@nixpkgs.nixlore.dev>
In-Reply-To: <190336@nixpkgs.nixlore.dev>
References: <190336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190336/commits/7c1ed5e69e4b185827d020558c87ba1567bd9c06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smart-open/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index b124a7c887e9..620e3c308f1d 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "smart-open";
-  version = "6.0.0";
+  version = "6.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "RaRe-Technologies";
     repo = "smart_open";
-    rev = "v${version}";
-    sha256 = "sha256-FEIJ1DBW0mz7n+J03C1Lg8uAs2ZxI0giM7+mvuNPyGg=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-N6xsWQyb04pS7YfWFLHehh/HTuHf3YMG5h/8JJ1H/3A=";
   };
 
   propagatedBuildInputs = [
