From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
Date: Wed, 27 Oct 2021 17:25:39 +0000
Message-ID: <143194.patch.566265f6e67f@nixpkgs.nixlore.dev>
In-Reply-To: <143194@nixpkgs.nixlore.dev>
References: <143194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143194/commits/566265f6e67fd2b3b7f575c28216613592e864e2
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/threema-desktop/default.nix  | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
index 0ad318617742..30bfde7a96f1 100644
--- a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
@@ -40,8 +40,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     mv $out/share/applications/threema.desktop $out/share/applications/threema-desktop.desktop
-    makeWrapper ${electron}/bin/electron \
-      $out/bin/threema \
+    makeWrapper ${electron}/bin/electron $out/bin/threema \
       --add-flags $out/lib/threema/resources/app.asar
   '';
 
