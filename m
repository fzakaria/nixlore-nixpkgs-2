From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lgogdownloader: add myself as maintainer
Date: Thu, 26 Aug 2021 23:48:44 +0000
Message-ID: <135842.patch.212cfed17cd2@nixpkgs.nixlore.dev>
In-Reply-To: <135842@nixpkgs.nixlore.dev>
References: <135842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135842/commits/212cfed17cd2016d3d6872c34547b88e475f3eae
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lgogdownloader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/lgogdownloader/default.nix b/pkgs/games/lgogdownloader/default.nix
index d92484cfef27..fba3af2b2736 100644
--- a/pkgs/games/lgogdownloader/default.nix
+++ b/pkgs/games/lgogdownloader/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
     description = "Unofficial downloader to GOG.com for Linux users. It uses the same API as the official GOGDownloader";
     homepage = "https://github.com/Sude-/lgogdownloader";
     license = licenses.wtfpl;
+    maintainers = with maintainers; [ _0x4A6F ];
     platforms = platforms.linux;
   };
 }
