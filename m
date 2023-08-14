From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] biber: use license from texlive source
Date: Mon, 14 Aug 2023 12:15:49 +0000
Message-ID: <249108.patch.d2cb5e364275@nixpkgs.nixlore.dev>
In-Reply-To: <249108@nixpkgs.nixlore.dev>
References: <249108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249108/commits/d2cb5e364275f197ed68d829ce34d440de902412
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/biber/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
index 8136266fbab9..bf4740802be3 100644
--- a/pkgs/tools/typesetting/biber/default.nix
+++ b/pkgs/tools/typesetting/biber/default.nix
@@ -29,7 +29,7 @@ perlPackages.buildPerlModule {
 
   meta = with lib; {
     description = "Backend for BibLaTeX";
-    license = with licenses; [ artistic1 gpl1Plus ];
+    license = biberSource.meta.license;
     platforms = platforms.unix;
     maintainers = [ maintainers.ttuegel ];
   };
