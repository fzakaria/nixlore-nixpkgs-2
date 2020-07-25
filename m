From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix typo
Date: Sat, 25 Jul 2020 19:27:00 +0000
Message-ID: <93844.patch.1f33516b5679@nixpkgs.nixlore.dev>
In-Reply-To: <93844@nixpkgs.nixlore.dev>
References: <93844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93844/commits/1f33516b5679384c49996968474bc22dc8bf1ba7
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kapman.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kapman.nix b/pkgs/applications/kde/kapman.nix
index 34790a7da76a..9e3ff1ed1f95 100644
--- a/pkgs/applications/kde/kapman.nix
+++ b/pkgs/applications/kde/kapman.nix
@@ -6,7 +6,7 @@ mkDerivation {
     homepage = "https://kde.org/applications/en/games/org.kde.kapman";
     description = "Kapman is a clone of the well known game Pac-Man";
     maintainers = with maintainers; [ freezeboy ];
-    licence = licences.gpl2Plus;
+    license = licences.gpl2Plus;
     platforms = platforms.linux;
   };
   nativeBuildInputs = [
