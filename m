From: "P33_ae" <marsweb@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add pname into python-modules/mxnet
Date: Sun, 21 Mar 2021 05:57:41 +0000
Message-ID: <117101.patch.bd72dc0ba228@nixpkgs.nixlore.dev>
In-Reply-To: <117101@nixpkgs.nixlore.dev>
References: <117101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117101/commits/bd72dc0ba2281b704349e1b6938f47fc622c44d4
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: P33_ae <marsweb@gmx.de>
---
 pkgs/development/python-modules/mxnet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
index 2ad3b9fd6df1..3fcb00f951fb 100644
--- a/pkgs/development/python-modules/mxnet/default.nix
+++ b/pkgs/development/python-modules/mxnet/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage {
-  inherit (pkgs.mxnet) name version src meta;
+  inherit (pkgs.mxnet) name pname version src meta;
 
   buildInputs = [ pkgs.mxnet ];
   propagatedBuildInputs = [ requests numpy graphviz ];
