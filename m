From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] osu-lazer-bin: set meta.mainProgram
Date: Fri, 06 Jan 2023 18:29:27 +0000
Message-ID: <209354.patch.5fead9f61ee4@nixpkgs.nixlore.dev>
In-Reply-To: <209354@nixpkgs.nixlore.dev>
References: <209354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209354/commits/5fead9f61ee477581840af4dbe03c1274cd0af9c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
index e4b7e0483071..d22d7fce171f 100644
--- a/pkgs/games/osu-lazer/bin.nix
+++ b/pkgs/games/osu-lazer/bin.nix
@@ -31,6 +31,7 @@ appimageTools.wrapType2 rec {
     ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = [ maintainers.delan ];
+    mainProgram = "osu!";
     platforms = [ "x86_64-linux" ];
   };
 }
