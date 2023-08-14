From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tmux: meta.mainProgram
Date: Mon, 14 Aug 2023 17:54:37 +0000
Message-ID: <249168.patch.21c6da069e94@nixpkgs.nixlore.dev>
In-Reply-To: <249168@nixpkgs.nixlore.dev>
References: <249168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249168/commits/21c6da069e94ebd6a9e59c143302476a0c1ea0e3
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #246386
---
 pkgs/tools/misc/tmux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index deb2ff2c4e12..34707ce834d4 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/tmux/tmux/raw/${finalAttrs.version}/CHANGES";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    mainProgram = "tmux";
     maintainers = with lib.maintainers; [ thammers fpletz srapenne ];
   };
 })
