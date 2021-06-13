From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/data/icons/whitesur-icon-theme/default.nix
Date: Sun, 13 Jun 2021 20:01:47 +0000
Message-ID: <126783.patch.9a0b2e118189@nixpkgs.nixlore.dev>
In-Reply-To: <126783@nixpkgs.nixlore.dev>
References: <126783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126783/commits/9a0b2e118189414d993c1fd702af8142740b520b
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/whitesur-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
index 0554e3cd7563..95f41caca1aa 100644
--- a/pkgs/data/icons/whitesur-icon-theme/default.nix
+++ b/pkgs/data/icons/whitesur-icon-theme/default.nix
@@ -20,7 +20,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ gtk3 ];
 
-  BuildInputs = [
+  buildInputs = [
     gnome-icon-theme
     gnome.adwaita-icon-theme
     hicolor-icon-theme
