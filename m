From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/41] fix copy origin
Date: Mon, 20 Jun 2022 12:25:54 +0000
Message-ID: <178320.patch.858a478c925c@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/858a478c925cd0db1219584de3013de65de1f771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index cac4e96d1761..045dcccd6788 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -203,7 +203,7 @@ in stdenv.mkDerivation {
     cp platform/debian/koreader.1 $out/share/man/man1
 
     mkdir -p $out/bin
-    cp source/platform/debian/koreader.sh $out/bin/koreader
+    cp platform/debian/koreader.sh $out/bin/koreader
 
     mkdir -p $out/lib
     cp -rL koreader-emulator-$($(CC) -dumpmachine)/koreader $out/lib/koreader
