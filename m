From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.notebook: update homepage
Date: Thu, 29 Jun 2023 15:43:08 +0000
Message-ID: <240556.patch.2ba5640edbe8@nixpkgs.nixlore.dev>
In-Reply-To: <240556@nixpkgs.nixlore.dev>
References: <240556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240556/commits/2ba5640edbe8de278c1e4e121febb123f5731172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notebook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 37cc248a20a1..9cd1e9c37a1e 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -91,7 +91,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "The Jupyter HTML notebook is a web-based notebook environment for interactive computing";
-    homepage = "https://jupyter.org/";
+    homepage = "https://github.com/jupyter/notebook";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fridh ];
     mainProgram = "jupyter-notebook";
