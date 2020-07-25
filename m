From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix typo
Date: Sat, 25 Jul 2020 19:14:32 +0000
Message-ID: <93841.patch.05d1dc2e8ec9@nixpkgs.nixlore.dev>
In-Reply-To: <93841@nixpkgs.nixlore.dev>
References: <93841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93841/commits/05d1dc2e8ec93615b570709826bd1bcce5eab8b8
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kigo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kigo.nix b/pkgs/applications/kde/kigo.nix
index d953b8aec9c8..b56f5deed6c2 100644
--- a/pkgs/applications/kde/kigo.nix
+++ b/pkgs/applications/kde/kigo.nix
@@ -6,7 +6,7 @@ mkDerivation {
     homepage = "https://kde.org/applications/en/games/org/kde.kigo";
     description = "Kigo est une implémentation libre du jeu de Go";
     maintainers = with maintainers; [ freezeboy ];
-    licence = licences.gpl2Plus;
+    licence = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
   nativeBuildInputs = [
