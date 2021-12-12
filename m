From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/papermc/default.nix
Date: Sun, 12 Dec 2021 01:47:03 +0000
Message-ID: <150354.patch.01299d235b2c@nixpkgs.nixlore.dev>
In-Reply-To: <150354@nixpkgs.nixlore.dev>
References: <150354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150354/commits/01299d235b2c77a62eebb3e058ca9d4fb23e1478
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Joel <jyooru+github@protonmail.ch>
(cherry picked from commit 53d7554d151c54489175fedca7f45a85d72ee59f)
---
 pkgs/games/papermc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index 0eb996bdf121..e1554bdcb410 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -4,7 +4,7 @@ let
   buildNum = "399";
   jar = fetchurl {
     url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
-    sha256 = "sha256-Vkvzp41nSsgoJLHcL846kHLf/yaehyNnNUqDq00G4nw=";
+    sha256 = "01374201dkzrx28phy87wji7kzjwx8bpjzv85bjl6672ziskbmpd";
   };
 in stdenv.mkDerivation {
   pname = "papermc";
