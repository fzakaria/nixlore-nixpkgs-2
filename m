From: "GKasparov" <60962839+GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-next: unstable-2022-02-05 -> unstable-2022-08-23
Date: Sun, 11 Sep 2022 02:05:27 +0000
Message-ID: <190738.patch.cfc8c93472f3@nixpkgs.nixlore.dev>
In-Reply-To: <190738@nixpkgs.nixlore.dev>
References: <190738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190738/commits/cfc8c93472f3f7d6fbc8908a7ee3b1078b85f4dd
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to keep up with picom-next.
---
 pkgs/applications/window-managers/picom/picom-next.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index d20d7a5ecceb..0471dbb60d84 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -2,12 +2,12 @@
 
 picom.overrideAttrs (oldAttrs: rec {
   pname = "picom-next";
-  version = "unstable-2022-02-05";
+  version = "unstable-2022-08-23";
   src = fetchFromGitHub {
     owner = "yshui";
     repo = "picom";
-    rev = "928963721c8789fc5f27949e8b0730771aab940d";
-    sha256 = "sha256-qu9HnUG5VQbiSgduW1oR/tVvzEckaD2TWzds4R5zI+Y=";
+    rev = "e0758eb5e572d5d7cf28f28e5e409f20e0bd2ded";
+    sha256 = "sha256-L0cFkKPFw92dx3P9jlkwgw7/otjUVkVZbOE0UT6gF+I=";
   };
   meta.maintainers = with lib.maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
 })
