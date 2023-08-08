From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] golden-cheetah-bin: add adamcstephens as maintainer
Date: Tue, 08 Aug 2023 00:53:55 +0000
Message-ID: <247837.patch.e58c588c2df0@nixpkgs.nixlore.dev>
In-Reply-To: <247837@nixpkgs.nixlore.dev>
References: <247837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247837/commits/e58c588c2df02300d779295dea2b2375f147c9fb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/golden-cheetah-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/golden-cheetah-bin/default.nix b/pkgs/applications/misc/golden-cheetah-bin/default.nix
index 2cc8765889c3..49e9f9df8cdd 100644
--- a/pkgs/applications/misc/golden-cheetah-bin/default.nix
+++ b/pkgs/applications/misc/golden-cheetah-bin/default.nix
@@ -30,7 +30,7 @@ appimageTools.wrapType2 {
     description = "Performance software for cyclists, runners and triathletes. This version includes the API Tokens for e.g. Strava";
     platforms = lib.platforms.linux;
     broken = !stdenv.isx86_64;
-    maintainers = with lib.maintainers; [ gador ];
+    maintainers = with lib.maintainers; [ gador adamcstephens ];
     license = lib.licenses.gpl2Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
