From: "Philipp Woelfel" <woelfel@ucalgary.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] license: gpl2Plus
Date: Sat, 15 Jan 2022 02:09:35 +0000
Message-ID: <155063.patch.57c9949a64a3@nixpkgs.nixlore.dev>
In-Reply-To: <155063@nixpkgs.nixlore.dev>
References: <155063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155063/commits/57c9949a64a32681d5305a3f3f103c2e9422c192
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/lightly-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/lightly-qt/default.nix b/pkgs/data/themes/lightly-qt/default.nix
index 9e4adc758515..8058cea788b1 100644
--- a/pkgs/data/themes/lightly-qt/default.nix
+++ b/pkgs/data/themes/lightly-qt/default.nix
@@ -35,7 +35,7 @@ mkDerivation rec {
   meta = {
     description = "A fork of breeze theme style that aims to be visually modern and minimalistic";
     homepage = "https://github.com/Luwx/Lightly";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ pwoelfel ];
     platforms = lib.platforms.all;
   };
