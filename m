From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamback: add missing build dependencies
Date: Wed, 16 Aug 2023 06:20:16 +0000
Message-ID: <249473.patch.aef68cf92676@nixpkgs.nixlore.dev>
In-Reply-To: <249473@nixpkgs.nixlore.dev>
References: <249473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249473/commits/aef68cf9267617874b4c5720857f33e436ba1420
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/steamback/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
index 44ee3db8db08..42e5ec3b2ef9 100644
--- a/pkgs/tools/games/steamback/default.nix
+++ b/pkgs/tools/games/steamback/default.nix
@@ -3,6 +3,8 @@
 , fetchPypi
 , pythonRelaxDepsHook
 , setuptools
+, setuptools-scm
+, wheel
 , pillow
 , psutil
 , async-tkinter-loop
@@ -23,6 +25,8 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [
     pythonRelaxDepsHook
+    setuptools-scm
+    wheel
   ];
 
   buildInputs = [
