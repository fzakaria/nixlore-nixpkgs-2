From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxmf: 1.3.1 -> 1.3.2
Date: Sun, 13 Dec 2026 07:15:42 +0000
Message-ID: <601723.patch.e089551e719c@nixpkgs.nixlore.dev>
In-Reply-To: <601723@nixpkgs.nixlore.dev>
References: <601723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601723/commits/e089551e719c87c60577470c7dc3cbe3bba111fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxmf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index 3702a87cba94..9a2d9b8a8f1c 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxmf";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "lxmf";
-    hash = "sha256-905ygZepWZofaUywV7gvbIlr8g3thhPusbFn3wK7GZ8=";
+    hash = "sha256-1+PCUrm+JLCK+SOZVeu78X4ArEIeGemTr+Iq/yLtM7s=";
   };
 
   build-system = [ setuptools ];
