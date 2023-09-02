From: "Ether Biswas" <etherrorcode404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordic: fix spelling mistake
Date: Sat, 02 Sep 2023 16:16:09 +0000
Message-ID: <252966.patch.21e176ca160a@nixpkgs.nixlore.dev>
In-Reply-To: <252966@nixpkgs.nixlore.dev>
References: <252966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252966/commits/21e176ca160aa3320475afc45ee56fb9fffcc7d3
X-GitHub-Login: etherbiswas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/nordic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index e7c4648e555a0..d70bb81d19bba 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -152,7 +152,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    description = "Gtk and KDE themes using the Nord color pallete";
+    description = "Gtk and KDE themes using the Nord color palette";
     homepage = "https://github.com/EliverLara/Nordic";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
