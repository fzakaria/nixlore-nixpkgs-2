From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix typo
Date: Sat, 25 Jul 2020 19:14:33 +0000
Message-ID: <93841.patch.14a6f0b0dc0a@nixpkgs.nixlore.dev>
In-Reply-To: <93841@nixpkgs.nixlore.dev>
References: <93841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93841/commits/14a6f0b0dc0aa49474c731c46d5c795b429148b9
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kigo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kigo.nix b/pkgs/applications/kde/kigo.nix
index b56f5deed6c2..24ce5cfbb52d 100644
--- a/pkgs/applications/kde/kigo.nix
+++ b/pkgs/applications/kde/kigo.nix
@@ -6,7 +6,7 @@ mkDerivation {
     homepage = "https://kde.org/applications/en/games/org/kde.kigo";
     description = "Kigo est une implémentation libre du jeu de Go";
     maintainers = with maintainers; [ freezeboy ];
-    licence = licenses.gpl2Plus;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
   nativeBuildInputs = [
