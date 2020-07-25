From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix typo
Date: Sat, 25 Jul 2020 19:20:10 +0000
Message-ID: <93843.patch.74e0cd80b0d1@nixpkgs.nixlore.dev>
In-Reply-To: <93843@nixpkgs.nixlore.dev>
References: <93843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93843/commits/74e0cd80b0d1bfbdad1491e489c322d6cfdc83ae
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kdiamond.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kdiamond.nix b/pkgs/applications/kde/kdiamond.nix
index 63f93df39001..26cd731beaf5 100644
--- a/pkgs/applications/kde/kdiamond.nix
+++ b/pkgs/applications/kde/kdiamond.nix
@@ -6,7 +6,7 @@ mkDerivation {
     homepage = "https://kde.org/applications/en/games/org.kde.kdiamond";
     description = "KDiamond is a single player puzzle game";
     maintainers = with maintainers; [ freezeboy ];
-    license = licences.gpl2Plus;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
   nativeBuildInputs = [
