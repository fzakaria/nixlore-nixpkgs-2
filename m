From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.langchain: 0.0.179 -> 0.0.180
Date: Thu, 25 May 2023 16:28:31 +0000
Message-ID: <234022.patch.ebe7dfe935c2@nixpkgs.nixlore.dev>
In-Reply-To: <234022@nixpkgs.nixlore.dev>
References: <234022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234022/commits/ebe7dfe935c20ae2a4c308c5588b7283ab1febfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 1251efaa1e93..0f150a393c3b 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -73,7 +73,7 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.0.179";
+  version = "0.0.180";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -82,7 +82,7 @@ buildPythonPackage rec {
     owner = "hwchase17";
     repo = "langchain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9MotnDsDXwdwVGuD3sO+FFWluPCHHXkQRH0B1zskLZg=";
+    hash = "sha256-5ZA5CXS9+NCyOXGbjgGk+iNCF/B2Wm4xRpR6t5uJ+yg=";
   };
 
   postPatch = ''
