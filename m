From: "TheBrainScrambler" <34945377+TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ioquake3: fix incorrect license gpl2Only -> gpl2Plus
Date: Sat, 19 Aug 2023 14:37:49 +0000
Message-ID: <250195.patch.b3e3d4037d6f@nixpkgs.nixlore.dev>
In-Reply-To: <250195@nixpkgs.nixlore.dev>
References: <250195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250195/commits/b3e3d4037d6fb200b3a10ea446bc6f7d6b22a303
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/ioquake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/quake3/ioquake/default.nix b/pkgs/games/quake3/ioquake/default.nix
index 73ee3bbb86a8..7161b9474f24 100644
--- a/pkgs/games/quake3/ioquake/default.nix
+++ b/pkgs/games/quake3/ioquake/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://ioquake3.org/";
     description = "A fast-paced 3D first-person shooter, a community effort to continue supporting/developing id's Quake III Arena";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
     mainProgram = "ioquake3";
     maintainers = with lib.maintainers; [ abbradar drupol eelco rvolosatovs ];
     platforms = lib.platforms.linux;
