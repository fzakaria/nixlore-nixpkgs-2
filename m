From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/misc/pandoc-include/default.nix: description
Date: Thu, 17 Mar 2022 08:26:50 +0000
Message-ID: <164552.patch.8d184980ea63@nixpkgs.nixlore.dev>
In-Reply-To: <164552@nixpkgs.nixlore.dev>
References: <164552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164552/commits/8d184980ea6367ec23dcc5cfd0c245ea6cd048c0
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pandoc-include/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
index 5156a6d77221..a0ce0f96b437 100644
--- a/pkgs/tools/misc/pandoc-include/default.nix
+++ b/pkgs/tools/misc/pandoc-include/default.nix
@@ -22,7 +22,7 @@ buildPythonApplication rec {
   pythonImportsCheck = [ "pandoc_include.main" ];
 
   meta = with lib; {
-    description = "Pandoc filter to allow file and header includes.";
+    description = "Pandoc filter to allow file and header includes";
     homepage = "https://github.com/DCsunset/pandoc-include";
     license = licenses.mit;
     maintainers = with maintainers; [ ppenguin ];
