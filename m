From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/misc/pandoc-include/default.nix
Date: Thu, 17 Mar 2022 08:26:49 +0000
Message-ID: <164552.patch.2ffb43143123@nixpkgs.nixlore.dev>
In-Reply-To: <164552@nixpkgs.nixlore.dev>
References: <164552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164552/commits/2ffb431431235aa3c8d8b5b9beb7c72b2c2f6975
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michele Guerini Rocco <rnhmjoj@users.noreply.github.com>
---
 pkgs/tools/misc/pandoc-include/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
index 6a21666a9720..5156a6d77221 100644
--- a/pkgs/tools/misc/pandoc-include/default.nix
+++ b/pkgs/tools/misc/pandoc-include/default.nix
@@ -19,7 +19,7 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [ natsort panflute ];
 
-  doCheck = false;
+  pythonImportsCheck = [ "pandoc_include.main" ];
 
   meta = with lib; {
     description = "Pandoc filter to allow file and header includes.";
