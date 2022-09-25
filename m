From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.docker: don't use a alias
Date: Sun, 25 Sep 2022 18:50:25 +0000
Message-ID: <192927.patch.7c5f76a5e122@nixpkgs.nixlore.dev>
In-Reply-To: <192927@nixpkgs.nixlore.dev>
References: <192927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192927/commits/7c5f76a5e1221037072fd172f26b106fde5adb5b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docker/default.nix b/pkgs/development/python-modules/docker/default.nix
index 48f454a69b4f..0a01d5e4792e 100644
--- a/pkgs/development/python-modules/docker/default.nix
+++ b/pkgs/development/python-modules/docker/default.nix
@@ -7,7 +7,7 @@
 , paramiko
 , pytestCheckHook
 , requests
-, setuptools_scm
+, setuptools-scm
 , urllib3
 , websocket-client
 }:
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools_scm
+    setuptools-scm
   ];
 
   propagatedBuildInputs = [
