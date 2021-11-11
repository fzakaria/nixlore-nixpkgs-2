From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/sphinxemoji/default.nix
Date: Thu, 11 Nov 2021 00:52:16 +0000
Message-ID: <145443.patch.e542abb0ee6f@nixpkgs.nixlore.dev>
In-Reply-To: <145443@nixpkgs.nixlore.dev>
References: <145443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145443/commits/e542abb0ee6f46ab4d3d0fb182417238d05dbf31
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonas Heinrich <onny@project-insanity.org>
---
 pkgs/development/python-modules/sphinxemoji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxemoji/default.nix b/pkgs/development/python-modules/sphinxemoji/default.nix
index c08dc24c84d5..342dd3f64e07 100644
--- a/pkgs/development/python-modules/sphinxemoji/default.nix
+++ b/pkgs/development/python-modules/sphinxemoji/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "sphinxemoji" ];
 
   meta = with lib; {
-    description = "extension to use emoji codes in your Sphinx documentation";
+    description = "Extension to use emoji codes in your Sphinx documentation";
     homepage = "https://github.com/sphinx-contrib/emojicodes";
     license = licenses.mit;
     maintainers = with maintainers; [ kaction ];
