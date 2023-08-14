From: "TheBrainScrambler" <34945377+TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: fix incorrect license gpl2Only -> gpl2Plus
Date: Mon, 14 Aug 2023 16:18:24 +0000
Message-ID: <249154.patch.bbc9b757ebe7@nixpkgs.nixlore.dev>
In-Reply-To: <249154@nixpkgs.nixlore.dev>
References: <249154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249154/commits/bbc9b757ebe701a061e06d9fe0cdc419027ec287
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/ioquake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/quake3/ioquake/default.nix b/pkgs/games/quake3/ioquake/default.nix
index f0d8ea56693b..c2ab3920ba42 100644
--- a/pkgs/games/quake3/ioquake/default.nix
+++ b/pkgs/games/quake3/ioquake/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     homepage = "https://ioquake3.org/";
     description = "First person shooter engine based on the Quake 3: Arena and Quake 3: Team Arena";
-    license = licenses.gpl2Only;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ rvolosatovs eelco abbradar ];
   };
