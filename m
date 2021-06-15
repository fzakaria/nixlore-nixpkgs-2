From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update buildGnomeExtension.nix
Date: Tue, 15 Jun 2021 09:50:27 +0000
Message-ID: <126921.patch.4416a8ab1711@nixpkgs.nixlore.dev>
In-Reply-To: <126921@nixpkgs.nixlore.dev>
References: <126921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126921/commits/4416a8ab17116446f758a02c2fc623d0e79c1a20
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/buildGnomeExtension.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
index 3be7f5c8789a..c5423678050d 100644
--- a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
+++ b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
@@ -20,6 +20,7 @@ let
 
   stdenv.mkDerivation {
     pname = "gnome-shell-extension-${pname}";
+    uuid = uuid;
     version = builtins.toString version;
     src = fetchzip {
       url = "https://extensions.gnome.org/extension-data/${
