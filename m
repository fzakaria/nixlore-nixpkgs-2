From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/games/cgoban/default.nix
Date: Thu, 15 Jul 2021 15:08:26 +0000
Message-ID: <130285.patch.1cdd1360d695@nixpkgs.nixlore.dev>
In-Reply-To: <130285@nixpkgs.nixlore.dev>
References: <130285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130285/commits/1cdd1360d69518d7250c6f5f672caa1c65ea05af
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cgoban/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
index ff1a2b239e7a..d08d71890eda 100644
--- a/pkgs/games/cgoban/default.nix
+++ b/pkgs/games/cgoban/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ adoptopenjdk-jre-bin makeWrapper ];
 
   src = fetchurl {
-    url = "http://files.gokgs.com/javaBin/cgoban.jar";
+    url = "http://web.archive.org/web/20210717230228/https://files.gokgs.com/javaBin/cgoban.jar";
     sha256 = "0srw1hqr9prgr9dagfbh2j6p9ivaj40kdpyhs6zjkg7lhnnrrrcv";
   };
 
@@ -36,4 +36,3 @@ stdenv.mkDerivation rec {
     platforms = adoptopenjdk-jre-bin.meta.platforms;
   };
 }
-
