From: "Linus Arver" <linusarver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/data/fonts/kreative-square-fonts/default.nix
Date: Sat, 30 Jan 2021 01:56:40 +0000
Message-ID: <111238.patch.2fd28dd73bca@nixpkgs.nixlore.dev>
In-Reply-To: <111238@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238/commits/2fd28dd73bcaa8de09e758391f70427c1a183251
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address comments.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/fonts/kreative-square-fonts/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
index 5bbc88856ccf..c578a68f00a1 100644
--- a/pkgs/data/fonts/kreative-square-fonts/default.nix
+++ b/pkgs/data/fonts/kreative-square-fonts/default.nix
@@ -17,9 +17,7 @@ fetchFromGitHub {
   sha256 = "15vvbbzv6b3jh7lxg77viycdd7yf3y8lxy54vs3rsrsxwncg0pak";
 
   meta = with lib; {
-    description = ''Kreative Square is a fullwidth scalable monospace font
-    designed specifically to support pseudographics, semigraphics, and private
-    use characters.'';
+    description = "Fullwidth scalable monospace font designed specifically to support pseudographics, semigraphics, and private use characters";
     homepage = "https://www.kreativekorp.com/software/fonts/ksquare.shtml";
     license = licenses.ofl;
     platforms = platforms.all;
