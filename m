From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] runelite: add mainProgram
Date: Mon, 11 Sep 2023 22:37:32 +0000
Message-ID: <254634.patch.1fd9b59f79c2@nixpkgs.nixlore.dev>
In-Reply-To: <254634@nixpkgs.nixlore.dev>
References: <254634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254634/commits/1fd9b59f79c25994107fbc43c60f1dbfb062c806
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runelite/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
index d86d1ddd79ea..5b362304a84b 100644
--- a/pkgs/games/runelite/default.nix
+++ b/pkgs/games/runelite/default.nix
@@ -49,5 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ kmeakin ];
     platforms = [ "x86_64-linux" ];
+    mainProgram = "runelite";
   };
 })
