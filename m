From: "karmakarmeghdip" <34504765+karmakarmeghdip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated version from v0.4.1 -> v0.5.0
Date: Mon, 17 Apr 2023 22:23:41 +0000
Message-ID: <226725.patch.b71412979f19@nixpkgs.nixlore.dev>
In-Reply-To: <226725@nixpkgs.nixlore.dev>
References: <226725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226725/commits/b71412979f1948045c933c815a51cdeb42b98692
X-GitHub-Login: karmakarmeghdip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-gtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
index 47cdc6e8ce9c..f2afb107cbe3 100644
--- a/pkgs/data/themes/catppuccin-gtk/default.nix
+++ b/pkgs/data/themes/catppuccin-gtk/default.nix
@@ -28,7 +28,7 @@ lib.checkListOfEnum "${pname}: tweaks" validTweaks tweaks
 
 stdenvNoCC.mkDerivation rec {
   inherit pname;
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "catppuccin";
