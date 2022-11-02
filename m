From: "IceDBorn" <github.envenomed@dralias.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waybar-hyprland: init at 0.9.14
Date: Wed, 02 Nov 2022 14:19:17 +0000
Message-ID: <199165.patch.70beaa94d24c@nixpkgs.nixlore.dev>
In-Reply-To: <199165@nixpkgs.nixlore.dev>
References: <199165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199165/commits/70beaa94d24cf37dc826d0259dcec9b999def946
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar-hyprland/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/waybar-hyprland/default.nix b/pkgs/applications/misc/waybar-hyprland/default.nix
index cfe447f658f1..d832872552e2 100644
--- a/pkgs/applications/misc/waybar-hyprland/default.nix
+++ b/pkgs/applications/misc/waybar-hyprland/default.nix
@@ -33,7 +33,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "waybar";
+  pname = "waybar-hyprland";
   version = "0.9.14";
 
   src = fetchFromGitHub {
