From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mat2: 0.13.1 -> 0.13.2
Date: Sat, 28 Jan 2023 18:48:35 +0000
Message-ID: <213204.patch.cda2faeb238f@nixpkgs.nixlore.dev>
In-Reply-To: <213204@nixpkgs.nixlore.dev>
References: <213204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213204/commits/cda2faeb238f2fb942f3176314621fd5f3e98307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://0xacab.org/jvoisin/mat2/-/compare/0.13.1...0.13.2

Changelog: https://0xacab.org/jvoisin/mat2/-/blob/0.13.2/CHANGELOG.md
---
 pkgs/development/python-modules/mat2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index fb44a1281c54..e467023a8793 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "mat2";
-  version = "0.13.1";
+  version = "0.13.2";
 
   disabled = pythonOlder "3.5";
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "jvoisin";
     repo = "mat2";
     rev = version;
-    hash = "sha256-/HcWVXguZf9cCGY0xlC7uMnLkSAqZ0DIAC6JUw2KKDs=";
+    hash = "sha256-gZl2VH7qCmjrM/UrXPief8hCQKkBHdjG8w0MQvkZ7wk=";
   };
 
   patches = [
