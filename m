From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup meta record
Date: Fri, 10 Jul 2020 17:27:50 +0000
Message-ID: <92883.patch.bf6559d0084f@nixpkgs.nixlore.dev>
In-Reply-To: <92883@nixpkgs.nixlore.dev>
References: <92883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92883/commits/bf6559d0084fa5defbb79636cc01d79b877a15a8
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/granatier.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/granatier.nix b/pkgs/applications/kde/granatier.nix
index 1106311e3100..f0b7cde5b2cc 100644
--- a/pkgs/applications/kde/granatier.nix
+++ b/pkgs/applications/kde/granatier.nix
@@ -5,7 +5,13 @@
 
 mkDerivation {
   name = "granatier";
-  meta = with lib; { maintainers = with maintainers; [ freezeboy ]; };
+  meta = with lib; {
+    homepage = "https://kde.org/applications/en/games/org.kde.granatier";
+    description = "Granatier is a clone of the classic Bomberman game";
+    maintainers = with maintainers; [ freezeboy ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
   nativeBuildInputs = [
     extra-cmake-modules
   ];
