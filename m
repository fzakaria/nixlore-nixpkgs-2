From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] greenfoot: update meta.license
Date: Sun, 06 Mar 2022 23:21:49 +0000
Message-ID: <163077.patch.a7b85451f842@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/a7b85451f84223bf164237596e4abab0dcc25738
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gpl2ClasspathPlus` is deprecated ;
use separate license end exceptions ids instead
---
 pkgs/applications/editors/greenfoot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/greenfoot/default.nix b/pkgs/applications/editors/greenfoot/default.nix
index 962710be2f50..415d5c98b9a5 100644
--- a/pkgs/applications/editors/greenfoot/default.nix
+++ b/pkgs/applications/editors/greenfoot/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A simple integrated development environment for Java";
     homepage = "https://www.greenfoot.org/";
-    license = licenses.gpl2ClasspathPlus;
+    license = with licenses; [ gpl2Plus /* WITH */ classpath-exception ];
     maintainers = [ maintainers.chvp ];
     platforms = platforms.unix;
   };
