From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prismlauncher: add meta.mainProgram attribute
Date: Tue, 19 Sep 2023 17:39:48 +0000
Message-ID: <256155.patch.a826685a0eba@nixpkgs.nixlore.dev>
In-Reply-To: <256155@nixpkgs.nixlore.dev>
References: <256155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256155/commits/a826685a0ebafc2cfc3af33cd2401dde0ab2e1da
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a147d14d0f5ddb46a9dc82b373222a387664eed)
---
 pkgs/games/prismlauncher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
index 63c6901326ee..9f260aaba9d5 100644
--- a/pkgs/games/prismlauncher/default.nix
+++ b/pkgs/games/prismlauncher/default.nix
@@ -98,6 +98,7 @@ rec {
   dontWrapQtApps = true;
 
   meta = with lib; {
+    mainProgram = "prismlauncher";
     homepage = "https://prismlauncher.org/";
     description = "A free, open source launcher for Minecraft";
     longDescription = ''
