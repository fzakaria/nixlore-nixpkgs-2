From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix typo
Date: Sat, 25 Jul 2020 19:27:01 +0000
Message-ID: <93844.patch.159306524f4d@nixpkgs.nixlore.dev>
In-Reply-To: <93844@nixpkgs.nixlore.dev>
References: <93844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93844/commits/159306524f4d490090f5cb510f7cedb5ccd49ad4
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kapman.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kapman.nix b/pkgs/applications/kde/kapman.nix
index 9e3ff1ed1f95..68af796dda4b 100644
--- a/pkgs/applications/kde/kapman.nix
+++ b/pkgs/applications/kde/kapman.nix
@@ -6,7 +6,7 @@ mkDerivation {
     homepage = "https://kde.org/applications/en/games/org.kde.kapman";
     description = "Kapman is a clone of the well known game Pac-Man";
     maintainers = with maintainers; [ freezeboy ];
-    license = licences.gpl2Plus;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
   nativeBuildInputs = [
