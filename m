From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-pagination: 0.16.4 -> 0.17.0
Date: Sun, 13 Dec 2026 12:16:54 +0000
Message-ID: <601823.patch.fce4cd0556fa@nixpkgs.nixlore.dev>
In-Reply-To: <601823@nixpkgs.nixlore.dev>
References: <601823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601823/commits/fce4cd0556fa372b87e2c8da2b566b83c04b8c2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fastapi-pagination/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-pagination/default.nix b/pkgs/development/python-modules/fastapi-pagination/default.nix
index ea7378ef2041..942c9deca352 100644
--- a/pkgs/development/python-modules/fastapi-pagination/default.nix
+++ b/pkgs/development/python-modules/fastapi-pagination/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-pagination";
-  version = "0.16.4";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uriyyo";
     repo = "fastapi-pagination";
     tag = finalAttrs.version;
-    hash = "sha256-NOAIR3LGG+YLZV+0pSQOm0zsicPE4fdq4+GRgc7Q3OE=";
+    hash = "sha256-fw+gSzXXjOSPU+mzch8agDomZReZfr5RNwTeW/kpSyE=";
   };
 
   build-system = [
