From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] frameworkintegration: no bashism
Date: Sat, 03 Apr 2021 21:38:35 +0000
Message-ID: <118438.patch.5ebdf39cd7d4@nixpkgs.nixlore.dev>
In-Reply-To: <118438@nixpkgs.nixlore.dev>
References: <118438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118438/commits/5ebdf39cd7d4faea7c249ab1d91306218f9821e0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/frameworkintegration.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
index c1be28f7a274..2bb8ff869846 100644
--- a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
+++ b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
@@ -15,6 +15,6 @@ mkDerivation {
   ];
   propagatedBuildInputs = [ kconfigwidgets kiconthemes ];
   postInstall=''
-    ln -s {${kpackage},$out}/libexec
+    ln -s {${kpackage}/libexec $out/libexec
   '';
 }
