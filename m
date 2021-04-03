From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update frameworkintegration.nix
Date: Sat, 03 Apr 2021 21:38:36 +0000
Message-ID: <118438.patch.9764c25a91c5@nixpkgs.nixlore.dev>
In-Reply-To: <118438@nixpkgs.nixlore.dev>
References: <118438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118438/commits/9764c25a91c50540f97cdefc5ff31b0b2a6e25e1
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/frameworkintegration.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
index 2bb8ff869846..86ceb1a5cfe9 100644
--- a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
+++ b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
@@ -15,6 +15,6 @@ mkDerivation {
   ];
   propagatedBuildInputs = [ kconfigwidgets kiconthemes ];
   postInstall=''
-    ln -s {${kpackage}/libexec $out/libexec
+    ln -s ${kpackage}/libexec $out/libexec
   '';
 }
