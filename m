From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update pkgs/development/compilers/gnatboot/default.nix
Date: Mon, 13 Jun 2022 23:00:35 +0000
Message-ID: <177579.patch.a713f77774e1@nixpkgs.nixlore.dev>
In-Reply-To: <177579@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579/commits/a713f77774e137996b6f3c1660455268523a744f
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/gnatboot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
index d02511ef1ee5..e8690baa55a7 100644
--- a/pkgs/development/compilers/gnatboot/default.nix
+++ b/pkgs/development/compilers/gnatboot/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out
-    cp -var * $out/
+    cp -ar * $out/
   '';
 
   passthru = {
