From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/sphinx-better-theme/default.nix
Date: Thu, 05 May 2022 00:31:04 +0000
Message-ID: <171595.patch.1c9de17994ee@nixpkgs.nixlore.dev>
In-Reply-To: <171595@nixpkgs.nixlore.dev>
References: <171595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171595/commits/1c9de17994eeac8b1583059c238ff711d4a7714f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/sphinx-better-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-better-theme/default.nix b/pkgs/development/python-modules/sphinx-better-theme/default.nix
index 7a4e28081107..b71e0422a2e1 100644
--- a/pkgs/development/python-modules/sphinx-better-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-better-theme/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "better" ];
 
   meta = with lib; {
-    homepage = "http://github.com/irskep/sphinx-better-theme";
+    homepage = "https://github.com/irskep/sphinx-better-theme";
     description = "Better Sphinx Theme";
     longDescription = ''
       This is a modified version of the default Sphinx theme with the following
