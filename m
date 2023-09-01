From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: add meta.mainProgram
Date: Fri, 01 Sep 2023 15:43:49 +0000
Message-ID: <252803.patch.7c83ddb1819d@nixpkgs.nixlore.dev>
In-Reply-To: <252803@nixpkgs.nixlore.dev>
References: <252803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252803/commits/7c83ddb1819da66e62f6c536cff825436a2a2d20
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/river/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 53714a03c5c3f..453dcf14d82e1 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       fortuneteller2k
       rodrgz
     ];
+    mainProgram = "river";
     platforms = lib.platforms.linux;
   };
 })
