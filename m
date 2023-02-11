From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extra-cmake-modules: use a better homepage
Date: Sat, 11 Feb 2023 05:23:07 +0000
Message-ID: <215769.patch.2636f8d82b40@nixpkgs.nixlore.dev>
In-Reply-To: <215769@nixpkgs.nixlore.dev>
References: <215769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215769/commits/2636f8d82b4079dfd894e3d0949952161f3c583b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, it defaults to https://kde.org/, which doesn't have
anything on it specific to extra-cmake-modules.

(cherry picked from commit 63a2b2278f7556cfa092cd1b9429c121168c4693)
---
 .../libraries/kde-frameworks/extra-cmake-modules/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
index ac7f75f5e742..dcd7a76acb33 100644
--- a/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/default.nix
@@ -19,7 +19,7 @@ mkDerivation {
 
   meta = with lib; {
     platforms = platforms.linux ++ platforms.darwin;
-    homepage = "http://www.kde.org";
+    homepage = "https://invent.kde.org/frameworks/extra-cmake-modules";
     license = licenses.bsd2;
   };
 }
