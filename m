From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.langchain: 0.0.162 -> 0.0.163
Date: Sun, 07 May 2023 03:18:11 +0000
Message-ID: <230436.patch.219fcef639cf@nixpkgs.nixlore.dev>
In-Reply-To: <230436@nixpkgs.nixlore.dev>
References: <230436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230436/commits/219fcef639cf6bb4ad403f5afe4cbfcc636f5784
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hwchase17/langchain/releases/tag/v0.0.163
---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index e3ecc27315eb..ae5d1dbe4805 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -62,7 +62,7 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.0.162";
+  version = "0.0.163";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -71,7 +71,7 @@ buildPythonPackage rec {
     owner = "hwchase17";
     repo = "langchain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-K+KogFVv217SSGBMg3adHt9O2Henv97gq3CdsAEt2vM=";
+    hash = "sha256-3oebRLMunzfz+fAS5h+HaabioIPXTJLJc0YAktLx4/U=";
   };
 
   postPatch = ''
