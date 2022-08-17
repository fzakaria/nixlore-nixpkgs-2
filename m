From: "Quantenzitrone" <74491719+Quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] adwaita-dark-amoled-theme: specified the license gpl3 -> gpl3Plus
Date: Wed, 17 Aug 2022 16:14:40 +0000
Message-ID: <187146.patch.ce4ef848f0aa@nixpkgs.nixlore.dev>
In-Reply-To: <187146@nixpkgs.nixlore.dev>
References: <187146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187146/commits/ce4ef848f0aa01b3b7fb5ca0518bf676550f5d0b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/adwaita-dark-amoled/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/adwaita-dark-amoled/default.nix b/pkgs/data/themes/adwaita-dark-amoled/default.nix
index 8f49a55f0808..7858cb318f9c 100644
--- a/pkgs/data/themes/adwaita-dark-amoled/default.nix
+++ b/pkgs/data/themes/adwaita-dark-amoled/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A full black GTK3 theme, based on Adwaita";
     homepage = "https://gitlab.com/tearch-linux/artworks/themes-and-icons/adwaita-dark-amoled";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ quantenzitrone ];
   };
