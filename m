From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.lektor: 3.3.0 -> 3.4.0b1
Date: Sat, 20 Aug 2022 10:26:16 +0000
Message-ID: <187576.patch.2d13bd2e23e8@nixpkgs.nixlore.dev>
In-Reply-To: <187576@nixpkgs.nixlore.dev>
References: <187576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187576/commits/2d13bd2e23e8f4306ff37a1364f6580145f3174b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lektor/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
index 0749a5470646..05dd99f56b9e 100644
--- a/pkgs/development/python-modules/lektor/default.nix
+++ b/pkgs/development/python-modules/lektor/default.nix
@@ -23,11 +23,12 @@
 , setuptools
 , watchdog
 , werkzeug
+, deprecated
 }:
 
 buildPythonPackage rec {
   pname = "lektor";
-  version = "3.3.5";
+  version = "3.4.0b1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -36,12 +37,13 @@ buildPythonPackage rec {
     owner = "lektor";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-i3SuvRREuq0EENDtXjQegdmz30RmH1HVqBwdjq/mkTM=";
+    hash = "sha256-uVLvxHlHqOMiRSoBi1wWxrN8tb78MO/QidHCE1uOXvc=";
   };
 
   propagatedBuildInputs = [
     babel
     click
+    deprecated
     exifread
     filetype
     flask
