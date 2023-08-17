From: "Ivan Popovych" <ivan@ipvych.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dualsensectl: set meta.mainProgram
Date: Thu, 17 Aug 2023 19:40:47 +0000
Message-ID: <249799.patch.7b541688eb73@nixpkgs.nixlore.dev>
In-Reply-To: <249799@nixpkgs.nixlore.dev>
References: <249799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249799/commits/7b541688eb73363ac5cff1c53ed02bbabb7c125b
X-GitHub-Login: ipvych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/dualsensectl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/games/dualsensectl/default.nix b/pkgs/tools/games/dualsensectl/default.nix
index cb17ba25d7f8..24c2c2940a7a 100644
--- a/pkgs/tools/games/dualsensectl/default.nix
+++ b/pkgs/tools/games/dualsensectl/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     description = "Linux tool for controlling PS5 DualSense controller";
     homepage = "https://github.com/nowrep/dualsensectl";
     license = licenses.gpl2Only;
+    mainProgram = "dualsensectl";
     maintainers = with maintainers; [ azuwis ];
     platforms = platforms.linux;
   };
