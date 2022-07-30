From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/data/themes/omni-gtk-theme/default.nix
Date: Sat, 30 Jul 2022 18:29:45 +0000
Message-ID: <184020.patch.7932c883cc0e@nixpkgs.nixlore.dev>
In-Reply-To: <184020@nixpkgs.nixlore.dev>
References: <184020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184020/commits/7932c883cc0e940fa985f8e7e4f680e7b6825b19
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/themes/omni-gtk-theme/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/omni-gtk-theme/default.nix b/pkgs/data/themes/omni-gtk-theme/default.nix
index 41bf1db435e5..b216eff6193a 100644
--- a/pkgs/data/themes/omni-gtk-theme/default.nix
+++ b/pkgs/data/themes/omni-gtk-theme/default.nix
@@ -17,8 +17,9 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/share/themes/${themeName}
-    cp -a {assets,gnome-shell,gtk-2.0,gtk-3.0,gtk-3.20,index.theme,metacity-1,unity,xfwm4} $out/share/themes/${themeName}
+
+    mkdir -p $out/share/themes/Omni
+    cp -a {assets,gnome-shell,gtk-2.0,gtk-3.0,gtk-3.20,index.theme,metacity-1,unity,xfwm4} $out/share/themes/Omni
 
     runHook postInstall
   '';
