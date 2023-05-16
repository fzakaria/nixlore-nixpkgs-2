From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain: 0.0.168 -> 0.0.170
Date: Tue, 16 May 2023 00:59:45 +0000
Message-ID: <232124.patch.9d149f24c0a4@nixpkgs.nixlore.dev>
In-Reply-To: <232124@nixpkgs.nixlore.dev>
References: <232124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232124/commits/9d149f24c0a47c4c342e79588748e13e484d6d82
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hwchase17/langchain/compare/refs/tags/v0.0.168...v0.0.170

Changelog: https://github.com/hwchase17/langchain/releases/tag/v0.0.170
---
 pkgs/development/python-modules/langchain/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 8404f8a8eaca..01518fe12e37 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -55,6 +55,7 @@
 , protobuf
 , steamship
 , pdfminer-six
+, lxml
   # test dependencies
 , pytest-vcr
 , pytest-asyncio
@@ -69,7 +70,7 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.0.168";
+  version = "0.0.170";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -78,7 +79,7 @@ buildPythonPackage rec {
     owner = "hwchase17";
     repo = "langchain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2L5yFkXr6dioEP1QAMXWX6x+IRbGUIW3cxLLxJJjkMI=";
+    hash = "sha256-0hV8X1c+vMJlynNud//hb164oTYmYlsmeSM4dKwC0G4=";
   };
 
   postPatch = ''
@@ -198,6 +199,7 @@ buildPythonPackage rec {
       # hnswlib
       steamship
       pdfminer-six
+      lxml
     ];
   };
 
