From: "Mr Hedgehog" <hedgehog@mrhedgehog.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sumneko-lua-language-server: Add mrhedgehog to maintainers
Date: Thu, 28 Apr 2022 16:58:54 +0000
Message-ID: <170795.patch.dd20da5289fa@nixpkgs.nixlore.dev>
In-Reply-To: <170795@nixpkgs.nixlore.dev>
References: <170795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170795/commits/dd20da5289fa21a1913c2a4d3ed3bf8a2b615b53
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sumneko-lua-language-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
index 81bf4dc8127c..a92d7a5aa62e 100644
--- a/pkgs/development/tools/sumneko-lua-language-server/default.nix
+++ b/pkgs/development/tools/sumneko-lua-language-server/default.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     description = "Lua Language Server coded by Lua";
     homepage = "https://github.com/sumneko/lua-language-server";
     license = licenses.mit;
-    maintainers = with maintainers; [ sei40kr ];
+    maintainers = with maintainers; [ sei40kr mrhedgehog ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "lua-language-server";
   };
