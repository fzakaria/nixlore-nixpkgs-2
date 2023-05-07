From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.langchain: 0.0.158 -> 0.0.159
Date: Sun, 07 May 2023 03:18:07 +0000
Message-ID: <230436.patch.5696dcbf2b5c@nixpkgs.nixlore.dev>
In-Reply-To: <230436@nixpkgs.nixlore.dev>
References: <230436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230436/commits/5696dcbf2b5c1f8fd4ae03c3800d9a0b6e1aa339
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hwchase17/langchain/releases/tag/v0.0.159
---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index a21b0b0ae1ac..31bdff25f749 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -61,7 +61,7 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.0.158";
+  version = "0.0.159";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -70,7 +70,7 @@ buildPythonPackage rec {
     owner = "hwchase17";
     repo = "langchain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-R8l7Y33CiTL4px5A7rB6PHMnSjvINZBrgANwUMFkls8=";
+    hash = "sha256-Q7sIwYD/5ELFLo3J9FNYIDpR999lGhgmp1H5LsvjHdM=";
   };
 
   postPatch = ''
