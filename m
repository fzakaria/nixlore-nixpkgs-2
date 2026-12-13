From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: 2.3.5 -> 2.3.6
Date: Sun, 13 Dec 2026 07:02:42 +0000
Message-ID: <601720.patch.489b255c5048@nixpkgs.nixlore.dev>
In-Reply-To: <601720@nixpkgs.nixlore.dev>
References: <601720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601720/commits/489b255c5048e773ada9b3df92fbd57e50215df4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 1b76f755247a..5eb74aed153f 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -33,11 +33,11 @@
 }:
 let
   pname = "nextcloud-talk-desktop";
-  version = "2.3.5"; # Ensure both hashes (Linux and Darwin) are updated!
+  version = "2.3.6"; # Ensure both hashes (Linux and Darwin) are updated!
 
   hashes = {
-    linux = "sha256-NbaiCkt7Xay8M2/BV3iHQTDEeXLud5cHyDuOZYpE6rQ=";
-    darwin = "sha256-X8nNpT7X06lMwdnv5O4RUFqBx3a+G7TjQGLnB4FhOqM=";
+    linux = "sha256-pYjh1Vwi80Ob6PtyYOk/JSdIMn3yW6MWohEYz/HeGO8=";
+    darwin = "sha256-vF6VdHyOGz3yz11Th+z6UgGRtzg1ZegI6aVx5Gv/AK8=";
   };
 
   # Only x86_64-linux is supported with Darwin support being universal
