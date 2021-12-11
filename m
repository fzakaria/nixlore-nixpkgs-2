From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] minecraft-server: add jyooru as maintainer
Date: Sat, 11 Dec 2021 07:16:13 +0000
Message-ID: <150197.patch.816234ecd9e9@nixpkgs.nixlore.dev>
In-Reply-To: <150197@nixpkgs.nixlore.dev>
References: <150197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150197/commits/816234ecd9e92c0fbd5a7d11be8e82423d933feb
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-server/derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minecraft-server/derivation.nix b/pkgs/games/minecraft-server/derivation.nix
index 8f0d5a02a838..eda7da943ca5 100644
--- a/pkgs/games/minecraft-server/derivation.nix
+++ b/pkgs/games/minecraft-server/derivation.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation {
     homepage = "https://minecraft.net";
     license = licenses.unfreeRedistributable;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice tomberek costrouc ];
+    maintainers = with maintainers; [ thoughtpolice tomberek costrouc jyooru ];
   };
 }
