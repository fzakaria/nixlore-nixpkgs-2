From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.nibe: 2.0.0 -> 2.1.4 (#219597)
Date: Fri, 17 Mar 2023 13:43:52 +0000
Message-ID: <221655.patch.c9ed3e993f22@nixpkgs.nixlore.dev>
In-Reply-To: <221655@nixpkgs.nixlore.dev>
References: <221655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221655/commits/c9ed3e993f22f38a5ee6841caf08a2f1a57a51a3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yozik04/nibe/releases/tag/2.1.0
https://github.com/yozik04/nibe/releases/tag/2.1.1
https://github.com/yozik04/nibe/releases/tag/2.1.2
https://github.com/yozik04/nibe/releases/tag/2.1.3
https://github.com/yozik04/nibe/releases/tag/2.1.4
---
 pkgs/development/python-modules/nibe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index ee51cdd7cd50..7c29e3e2e7b9 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "nibe";
-  version = "2.0.0";
+  version = "2.1.4";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "yozik04";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-e5rKtVFSlB4sFBrBHKrZmHq/sJEL9VZejSpUgeCwCzw=";
+    hash = "sha256-gz5+vGjZAU+sBqtQJWi8MR5PL7ZpKQcdR6CmImxEi28=";
   };
 
   nativeBuildInputs = [
