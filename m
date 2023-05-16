From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/tcl-fcgi/default.nix
Date: Tue, 16 May 2023 10:32:55 +0000
Message-ID: <232208.patch.a5aaffabacc3@nixpkgs.nixlore.dev>
In-Reply-To: <232208@nixpkgs.nixlore.dev>
References: <232208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232208/commits/a5aaffabacc3652ee96886f0bb3279f99fbe88ab
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/tcl-fcgi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tcl-fcgi/default.nix b/pkgs/development/libraries/tcl-fcgi/default.nix
index c85670035433..b005d4c532fc 100644
--- a/pkgs/development/libraries/tcl-fcgi/default.nix
+++ b/pkgs/development/libraries/tcl-fcgi/default.nix
@@ -21,7 +21,7 @@ tcl.mkTclDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/${src.owner}/${src.repo}";
+    homepage = "https://github.com/mpcjanssen/tcl-fcgi";
     description = "Tcl interface for the FastCGI protocol";
     license = licenses.bsd2;
     platforms = tclx.meta.platforms;
