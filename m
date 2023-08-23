From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.afdko: add ninja to nativeBuildInputs
Date: Wed, 23 Aug 2023 14:16:26 +0000
Message-ID: <250987.patch.217dd8fc8a07@nixpkgs.nixlore.dev>
In-Reply-To: <250987@nixpkgs.nixlore.dev>
References: <250987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250987/commits/217dd8fc8a075eedb30c9a0d584f68d9cb702423
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes ERROR: Missing dependencies: ninja
---
 pkgs/development/python-modules/afdko/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index dc14fdf51ac61..214a85f8c9152 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -23,6 +23,7 @@
 , setuptools-scm
 , scikit-build
 , cmake
+, ninja
 , antlr4_9
 , libxml2
 , pytestCheckHook
@@ -47,6 +48,7 @@ buildPythonPackage rec {
     setuptools-scm
     scikit-build
     cmake
+    ninja
   ];
 
   buildInputs = [
