From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] picom-next: correct oldAttrs maintainers ref.
Date: Tue, 19 Oct 2021 05:14:26 +0000
Message-ID: <142171.patch.82f0050163d2@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/82f0050163d24a14a8382d9c06f6ea8d7ef5df52
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-next.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index 2084a07f8b5c..1215ea15ed79 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -9,5 +9,5 @@ picom.overrideAttrs (oldAttrs: rec {
       rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
       sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
       };
-    meta.maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
+    meta.maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
   })
