From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/sphinx-argparse/default.nix
Date: Fri, 19 Aug 2022 07:25:11 +0000
Message-ID: <187400.patch.d58252c4fcca@nixpkgs.nixlore.dev>
In-Reply-To: <187400@nixpkgs.nixlore.dev>
References: <187400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187400/commits/d58252c4fccaa70116d429a7ede8399b2cd9c5fb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-argparse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-argparse/default.nix b/pkgs/development/python-modules/sphinx-argparse/default.nix
index 2a1f225d575b..60ef3ceb48e8 100644
--- a/pkgs/development/python-modules/sphinx-argparse/default.nix
+++ b/pkgs/development/python-modules/sphinx-argparse/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    # Fix tests for python-3.10 and add 3.10 to CI matrix 
+    # Fix tests for python-3.10 and add 3.10 to CI matrix
     # Should be fixed in versions > 0.3.1
     # https://github.com/ashb/sphinx-argparse/pull/3
     substituteInPlace sphinxarg/parser.py \
