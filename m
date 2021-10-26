From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/text/uniscribe/default.nix
Date: Tue, 26 Oct 2021 12:37:41 +0000
Message-ID: <142990.patch.53a00ea51bbd@nixpkgs.nixlore.dev>
In-Reply-To: <142990@nixpkgs.nixlore.dev>
References: <142990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142990/commits/53a00ea51bbd416b189242c61402627b37fabce3
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/text/uniscribe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/uniscribe/default.nix b/pkgs/tools/text/uniscribe/default.nix
index 169d6c250795..e7b9cedd2b8c 100644
--- a/pkgs/tools/text/uniscribe/default.nix
+++ b/pkgs/tools/text/uniscribe/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   passthru.updateScript = bundlerUpdateScript "uniscribe";
 
   meta = with lib; {
-    description = "Explains  Unicode characters/code points: Displays their name, category, and shows compositions";
+    description = "Explains Unicode characters/code points: Displays their name, category, and shows compositions";
     homepage = "https://github.com/janlelis/uniscribe";
     license = licenses.mit;
     maintainers = with maintainers; [ kjeremy ];
