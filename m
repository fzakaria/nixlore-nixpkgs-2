From: "Vadim Peretokin" <vperetokin@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update homepage to https
Date: Sun, 26 Dec 2021 18:32:51 +0000
Message-ID: <152264.patch.c8ef62ac2d21@nixpkgs.nixlore.dev>
In-Reply-To: <152264@nixpkgs.nixlore.dev>
References: <152264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152264/commits/c8ef62ac2d21b83e72e9f8fff1214b3ca5442a99
X-GitHub-Login: vadi2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 9d8898b119e1..aacc15d19b97 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Crossplatform mud client";
-    homepage = "http://mudlet.org/";
+    homepage = "https://mudlet.org";
     maintainers = [ maintainers.wyvie maintainers.pstn ];
     platforms = platforms.linux;
     license = licenses.gpl2;
