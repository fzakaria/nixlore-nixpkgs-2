From: "Rampoina" <rampoina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change the link to the patch to a stable link
Date: Sat, 25 Mar 2023 17:13:30 +0000
Message-ID: <223103.patch.abbd22e2b6d4@nixpkgs.nixlore.dev>
In-Reply-To: <223103@nixpkgs.nixlore.dev>
References: <223103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223103/commits/abbd22e2b6d44f6315ebb7b3dae3551d2cb8f230
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lmms/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
index f3e2ca26291e..01b84780607b 100644
--- a/pkgs/applications/audio/lmms/default.nix
+++ b/pkgs/applications/audio/lmms/default.nix
@@ -39,7 +39,7 @@ mkDerivation rec {
 
   patches = [
     (fetchpatch {
-      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/packages/lmms/trunk/lmms-carla-export.patch";
+      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/cf64acc45e3264c6923885867e2dbf8b7586a36b/trunk/lmms-carla-export.patch";
       sha256 = "sha256-wlSewo93DYBN2PvrcV58dC9kpoo9Y587eCeya5OX+j4=";
     })
   ];
