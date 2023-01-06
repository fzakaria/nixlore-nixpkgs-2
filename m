From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] osu-lazer-bin: set meta.sourceProvenance
Date: Fri, 06 Jan 2023 18:29:26 +0000
Message-ID: <209354.patch.2503cf5ba2d5@nixpkgs.nixlore.dev>
In-Reply-To: <209354@nixpkgs.nixlore.dev>
References: <209354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209354/commits/2503cf5ba2d579df89522af8af965798fa268755
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
index 6ab5c4470106..e4b7e0483071 100644
--- a/pkgs/games/osu-lazer/bin.nix
+++ b/pkgs/games/osu-lazer/bin.nix
@@ -29,6 +29,7 @@ appimageTools.wrapType2 rec {
       cc-by-nc-40
       unfreeRedistributable # osu-framework contains libbass.so in repository
     ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = [ maintainers.delan ];
     platforms = [ "x86_64-linux" ];
   };
