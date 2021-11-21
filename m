From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-next: unstable-2021-10-31 -> unstable-2021-11-19
Date: Sun, 21 Nov 2021 17:00:06 +0000
Message-ID: <146901.patch.87ae243d2e51@nixpkgs.nixlore.dev>
In-Reply-To: <146901@nixpkgs.nixlore.dev>
References: <146901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146901/commits/87ae243d2e51263865e6a94778928c66f08bd254
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-next.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index 67b510396f7d..88b00c2731db 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -2,12 +2,12 @@
 
 picom.overrideAttrs (oldAttrs: rec {
   pname = "picom-next";
-  version = "unstable-2021-10-31";
+  version = "unstable-2021-11-19";
   src = fetchFromGitHub {
     owner = "yshui";
     repo = "picom";
-    rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
-    sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
+    rev = "1c7a4ff5a3cd5f3e25abcac0196896eea5939dce";
+    sha256 = "sha256-2uy2ofXhEWKuM+nEUqU16c85UGt6fJGtPZj+az907aw=";
   };
   meta.maintainers = with lib.maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
 })
