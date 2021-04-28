From: "ikervagyok" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rofi-power-menu: Added maintainer
Date: Wed, 28 Apr 2021 13:55:08 +0000
Message-ID: <121028.patch.b50096409ee2@nixpkgs.nixlore.dev>
In-Reply-To: <121028@nixpkgs.nixlore.dev>
References: <121028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121028/commits/b50096409ee23f527132961e8dc8555d73932751
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-power-menu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi-power-menu/default.nix b/pkgs/applications/misc/rofi-power-menu/default.nix
index c4f82264bca1..657796a5972a 100644
--- a/pkgs/applications/misc/rofi-power-menu/default.nix
+++ b/pkgs/applications/misc/rofi-power-menu/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Shows a Power/Lock menu with Rofi";
     homepage = "https://github.com/jluttine/rofi-power-menu";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ ikervagyok ];
     platforms = platforms.linux;
   };
 }
