From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/data/themes/lightly-qt/default.nix
Date: Sat, 15 Jan 2022 02:09:34 +0000
Message-ID: <155063.patch.3db469781ad1@nixpkgs.nixlore.dev>
In-Reply-To: <155063@nixpkgs.nixlore.dev>
References: <155063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155063/commits/3db469781ad1de6f667d55b9f4cb88db127b5b77
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code style changes

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/data/themes/lightly-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/lightly-qt/default.nix b/pkgs/data/themes/lightly-qt/default.nix
index 311c7ca68ec0..9e4adc758515 100644
--- a/pkgs/data/themes/lightly-qt/default.nix
+++ b/pkgs/data/themes/lightly-qt/default.nix
@@ -36,7 +36,7 @@ mkDerivation rec {
     description = "A fork of breeze theme style that aims to be visually modern and minimalistic";
     homepage = "https://github.com/Luwx/Lightly";
     license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.pwoelfel ];
+    maintainers = with lib.maintainers; [ pwoelfel ];
     platforms = lib.platforms.all;
   };
 }
