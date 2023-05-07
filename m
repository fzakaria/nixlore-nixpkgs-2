From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.langchain: 0.0.159 -> 0.0.160
Date: Sun, 07 May 2023 03:18:08 +0000
Message-ID: <230436.patch.c9582fd6a8ac@nixpkgs.nixlore.dev>
In-Reply-To: <230436@nixpkgs.nixlore.dev>
References: <230436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230436/commits/c9582fd6a8acbffea86ea27df20de236f335ff4f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hwchase17/langchain/releases/tag/v0.0.160
---
 pkgs/development/python-modules/langchain/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 31bdff25f749..41ae1bff9547 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -47,6 +47,7 @@
 , atlassian-python-api
 , duckduckgo-search
 , lark
+, jq
   # test dependencies
 , pytest-vcr
 , pytest-asyncio
@@ -61,7 +62,7 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.0.159";
+  version = "0.0.160";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -70,7 +71,7 @@ buildPythonPackage rec {
     owner = "hwchase17";
     repo = "langchain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Q7sIwYD/5ELFLo3J9FNYIDpR999lGhgmp1H5LsvjHdM=";
+    hash = "sha256-w77FYk2CigyMVv/hDjUJiWZoWyL+HEaTgi4ZKitJ/js=";
   };
 
   postPatch = ''
@@ -184,6 +185,7 @@ buildPythonPackage rec {
       pexpect
       # pyvespa
       # O365
+      jq
     ];
   };
 
