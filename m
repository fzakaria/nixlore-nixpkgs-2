From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/gast/default.nix
Date: Fri, 23 Jul 2021 13:20:47 +0000
Message-ID: <131237.patch.2b871bb8d6ef@nixpkgs.nixlore.dev>
In-Reply-To: <131237@nixpkgs.nixlore.dev>
References: <131237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131237/commits/2b871bb8d6efa4a662e681d3b784a92d469c3f25
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gast/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
index 9cd32a9493ba..6d18a7ba6d11 100644
--- a/pkgs/development/python-modules/gast/default.nix
+++ b/pkgs/development/python-modules/gast/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ astunparse ];
+
   meta = with lib; {
     description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module.";
     homepage = "https://github.com/serge-sans-paille/gast/";
