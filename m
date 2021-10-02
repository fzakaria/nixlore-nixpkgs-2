From: "poultryghast" <murp8752@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultimate-oldschool-pc-font-pack: link to changelog
Date: Sat, 02 Oct 2021 05:03:24 +0000
Message-ID: <140237.patch.778f67d5e0be@nixpkgs.nixlore.dev>
In-Reply-To: <140237@nixpkgs.nixlore.dev>
References: <140237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140237/commits/778f67d5e0becb734057ef155f37a09414bcdd18
X-GitHub-Login: xjzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix b/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix
index b1da06ccd8b4..d34ebaf6d8f3 100644
--- a/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix
+++ b/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix
@@ -16,6 +16,7 @@ fetchzip {
   meta = with lib; {
     description = "The Ultimate Oldschool PC Font Pack (TTF Fonts)";
     homepage = "https://int10h.org/oldschool-pc-fonts/";
+    changelog = "https://int10h.org/oldschool-pc-fonts/readme/#history";
     license = licenses.cc-by-sa-40;
     maintainers = [ maintainers.endgame ];
   };
