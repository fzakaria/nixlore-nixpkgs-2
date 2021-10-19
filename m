From: "GKasparov" <60962839+GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] picom-next: whitespace in picom-next.nix
Date: Tue, 19 Oct 2021 05:14:23 +0000
Message-ID: <142171.patch.459a2189fbd4@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/459a2189fbd4706580dfd4ae131d0bf223e41d85
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-next.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index 1adb79260e95..c17acf3bcb3c 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -9,4 +9,3 @@ picom.overrideAttrs (oldAttrs: rec {
       };
     meta.maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
   })
-
