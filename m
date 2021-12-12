From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/games/papermc/default.nix
Date: Sun, 12 Dec 2021 01:47:02 +0000
Message-ID: <150354.patch.c53981f935ab@nixpkgs.nixlore.dev>
In-Reply-To: <150354@nixpkgs.nixlore.dev>
References: <150354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150354/commits/c53981f935ab1ca780b5afa18ec58718f89ca079
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Joel <jyooru+github@protonmail.ch>
(cherry picked from commit 86f325b117bcc45d44f05a5a4da89c2d03bb41c4)
---
 pkgs/games/papermc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index 5b149a462c21..0eb996bdf121 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -3,7 +3,7 @@ let
   mcVersion = "1.17.1";
   buildNum = "399";
   jar = fetchurl {
-    url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
     sha256 = "sha256-Vkvzp41nSsgoJLHcL846kHLf/yaehyNnNUqDq00G4nw=";
   };
 in stdenv.mkDerivation {
