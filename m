From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] toil: update homepage
Date: Wed, 21 Jul 2021 02:21:29 +0000
Message-ID: <130897.patch.aee461ddb4cd@nixpkgs.nixlore.dev>
In-Reply-To: <130897@nixpkgs.nixlore.dev>
References: <130897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130897/commits/aee461ddb4cd3e48c0bfd1b0039dcfb9a9db1355
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/toil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/toil/default.nix b/pkgs/applications/science/misc/toil/default.nix
index bf3edab740db..a25fbe7565ce 100644
--- a/pkgs/applications/science/misc/toil/default.nix
+++ b/pkgs/applications/science/misc/toil/default.nix
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication rec {
   pythonImportsCheck = [ "toil" ];
 
   meta = with lib; {
-    homepage = "http://toil.ucsc-cgl.org";
+    homepage = "https://toil.ucsc-cgl.org/";
     license = with licenses; [ asl20 ];
     description = "Workflow engine written in pure Python";
     maintainers = with maintainers; [ veprbl ];
