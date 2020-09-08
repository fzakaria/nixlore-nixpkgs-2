From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon.warpinator: license fix
Date: Tue, 08 Sep 2020 15:06:13 +0000
Message-ID: <97457.patch.9b9d0fd5d536@nixpkgs.nixlore.dev>
In-Reply-To: <97457@nixpkgs.nixlore.dev>
References: <97457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97457/commits/9b9d0fd5d5369cf138ea1fa09f6ebd6155a26b9a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
