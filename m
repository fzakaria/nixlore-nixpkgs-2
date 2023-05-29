From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.shlib: 1.5 -> 1.6
Date: Mon, 29 May 2023 04:50:39 +0000
Message-ID: <234733.patch.c81f3c71e803@nixpkgs.nixlore.dev>
In-Reply-To: <234733@nixpkgs.nixlore.dev>
References: <234733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234733/commits/c81f3c71e803418fbdf5a73a2fca7cf57ce7285d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/shlib/default.nix b/pkgs/development/python-modules/shlib/default.nix
index 1b7c3b9b8fe6..03c94140a54e 100644
--- a/pkgs/development/python-modules/shlib/default.nix
+++ b/pkgs/development/python-modules/shlib/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "shlib";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "shlib";
-    rev = "v${version}";
-    hash = "sha256-2fwRxa64QXKJuhYwt9Z4BxhTeq1iwbd/IznfxPUjeSM=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-f2jJgpjybutCpYnIT+RihtoA1YlXdhTs+MvV8bViSMQ=";
   };
 
   pythonImportsCheck = [ "shlib" ];
