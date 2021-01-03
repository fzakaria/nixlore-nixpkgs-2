From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zdbsp: update maintainers
Date: Sun, 03 Jan 2021 09:53:52 +0000
Message-ID: <108299.patch.58d6dc335959@nixpkgs.nixlore.dev>
In-Reply-To: <108299@nixpkgs.nixlore.dev>
References: <108299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108299/commits/58d6dc335959c035113314efec6ba9699729c207
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zdoom/zdbsp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/zdoom/zdbsp.nix b/pkgs/games/zdoom/zdbsp.nix
index e45563588b76..3dc523b49855 100644
--- a/pkgs/games/zdoom/zdbsp.nix
+++ b/pkgs/games/zdoom/zdbsp.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     description = "ZDoom's internal node builder for DOOM maps";
     homepage = "https://zdoom.org/wiki/ZDBSP";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ertes ];
+    maintainers = with maintainers; [ lassulus siraben ];
     platforms = platforms.unix;
   };
 }
