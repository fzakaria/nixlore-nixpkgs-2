From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cinnamon.warpinator: license fix
Date: Wed, 09 Sep 2020 21:56:37 +0000
Message-ID: <97604.patch.8b6f99c4c55c@nixpkgs.nixlore.dev>
In-Reply-To: <97604@nixpkgs.nixlore.dev>
References: <97604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97604/commits/8b6f99c4c55caf020391eca65b1c54a83a8d7311
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b9d0fd5d5369cf138ea1fa09f6ebd6155a26b9a)
---
 pkgs/desktops/cinnamon/warpinator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/warpinator/default.nix b/pkgs/desktops/cinnamon/warpinator/default.nix
index 279b046be9f8..5e37cff3d0a8 100644
--- a/pkgs/desktops/cinnamon/warpinator/default.nix
+++ b/pkgs/desktops/cinnamon/warpinator/default.nix
@@ -72,7 +72,7 @@ python3.pkgs.buildPythonApplication rec  {
   meta = with stdenv.lib; {
     homepage = "https://github.com/linuxmint/warpinator";
     description = "Share files across the LAN";
-    license = licenses.gpl3plus;
+    license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = [ maintainers.mkg20001 ];
   };
