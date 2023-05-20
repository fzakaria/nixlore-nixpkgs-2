From: "Tomo" <68489118+tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discord-gamesdk: specify `sourceProvenance`
Date: Sat, 20 May 2023 07:20:38 +0000
Message-ID: <232962.patch.ea5cd9c33511@nixpkgs.nixlore.dev>
In-Reply-To: <232962@nixpkgs.nixlore.dev>
References: <232962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232962/commits/ea5cd9c3351179063fff991e9b673c83f8458f3e
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/discord-gamesdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
index 513eebe7124f..5e17d1788dab 100644
--- a/pkgs/development/libraries/discord-gamesdk/default.nix
+++ b/pkgs/development/libraries/discord-gamesdk/default.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     description = "Library to allow other programs to interact with the Discord desktop application";
     license = licenses.unfree;
     maintainers = with maintainers; [ tomodachi94 ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "x86_64-windows" ];
   };
 }
