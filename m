From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] move inkscape to nativeBuildInputs
Date: Fri, 25 Jun 2021 12:34:35 +0000
Message-ID: <128092.patch.e059fd2051d3@nixpkgs.nixlore.dev>
In-Reply-To: <128092@nixpkgs.nixlore.dev>
References: <128092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128092/commits/e059fd2051d3009bc5b6fd195ee0d1e172e86ffb
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nextcloud-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index 3bf4e8d9e529..8635b882fc95 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -38,6 +38,7 @@ mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     cmake
+    inkscape
   ];
 
   buildInputs = [
@@ -54,7 +55,6 @@ mkDerivation rec {
     qtgraphicaleffects
     qtwebsockets
     sqlite
-    inkscape
   ];
 
   qtWrapperArgs = [
