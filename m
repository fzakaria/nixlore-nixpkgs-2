From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix typo
Date: Sat, 25 Jul 2020 19:14:59 +0000
Message-ID: <93842.patch.ac68c3b066c0@nixpkgs.nixlore.dev>
In-Reply-To: <93842@nixpkgs.nixlore.dev>
References: <93842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93842/commits/ac68c3b066c085d2f8c50e63f33bd1fac90b0e5f
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/killbots.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/killbots.nix b/pkgs/applications/kde/killbots.nix
index 02bd9fa910ad..ec9b6de82c90 100644
--- a/pkgs/applications/kde/killbots.nix
+++ b/pkgs/applications/kde/killbots.nix
@@ -6,7 +6,7 @@ mkDerivation {
     homepage = "https://kde.org/applications/en/games/org.kde.killbots";
     description = "A game where you avoid robots";
     maintainers = with maintainers; [ freezeboy ];
-    license = licences.gpl2Plus;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
   nativeBuildInputs = [
