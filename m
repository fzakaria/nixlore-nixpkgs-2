From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] picom-next: once again, fixed maintainers
Date: Tue, 19 Oct 2021 05:14:28 +0000
Message-ID: <142171.patch.fa1a6f930f50@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/fa1a6f930f50cd97e5391c5611546bcc2bf9ecca
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-next.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index 493347cbda54..fb0f2e05adfe 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -9,5 +9,5 @@ picom.overrideAttrs (oldAttrs: rec {
       rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
       sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
       };
-    meta.maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
+    meta.maintainers = with lib.maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
   })
