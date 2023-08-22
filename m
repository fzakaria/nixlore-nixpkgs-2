From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.holidays: 0.32 -> 0.33
Date: Tue, 22 Aug 2023 07:08:46 +0000
Message-ID: <250693.patch.e1117f917bbd@nixpkgs.nixlore.dev>
In-Reply-To: <250693@nixpkgs.nixlore.dev>
References: <250693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250693/commits/e1117f917bbd1d1749dc2fdfe7e043e29c19526c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 4af0fa0c3dc12..9c503aa964a67 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "holidays";
-  version = "0.32";
+  version = "0.33";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "dr-prodigy";
     repo = "python-holidays";
     rev = "refs/tags/v.${version}";
-    hash = "sha256-R0VQWyJKGpXrbh4VqMoo5Q6T+lkh9siWNu6KwocbmKU=";
+    hash = "sha256-KX0jJJiAEn3Z7bjxuUtvj0rgkYSDLpQyIYHHett8AUU=";
   };
 
   propagatedBuildInputs = [
