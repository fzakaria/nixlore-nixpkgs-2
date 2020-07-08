From: "Kyle Ondy" <kyle@ondy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaceship-prompt: enable on darwin
Date: Wed, 08 Jul 2020 14:44:56 +0000
Message-ID: <92718.patch.b1792aab1280@nixpkgs.nixlore.dev>
In-Reply-To: <92718@nixpkgs.nixlore.dev>
References: <92718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92718/commits/b1792aab12808384405a8ea5d9380d54a54da387
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit enable spaceship-prompt to be used on darwin machines.
---
 pkgs/shells/zsh/spaceship-prompt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/spaceship-prompt/default.nix b/pkgs/shells/zsh/spaceship-prompt/default.nix
index e1839d5dd07f..feb82790e87f 100644
--- a/pkgs/shells/zsh/spaceship-prompt/default.nix
+++ b/pkgs/shells/zsh/spaceship-prompt/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "Zsh prompt for Astronauts";
     homepage = "https://github.com/denysdovhan/spaceship-prompt/";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ nyanloutre ];
   };
 }
