From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.pop-shell: unstable-2022-10-11 -> unstable-2023-04-05
Date: Tue, 18 Apr 2023 09:06:17 +0000
Message-ID: <226825.patch.b4f4557d8524@nixpkgs.nixlore.dev>
In-Reply-To: <226825@nixpkgs.nixlore.dev>
References: <226825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226825/commits/b4f4557d85243654a2f793e817519ab325fda954
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This supports GNOME 44.
---
 pkgs/desktops/gnome/extensions/pop-shell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index 839a4d9949f2..096939c9fa94 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-pop-shell";
-  version = "unstable-2022-10-11";
+  version = "unstable-2023-04-05";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "shell";
-    rev = "886a069c0582b371e90ac3602b1747ea5fba616c";
-    hash = "sha256-DwJ3IFhYuEW0LQrmN/mOspEiudj4X5BCLhdOyP74EVs=";
+    rev = "fab66e19a91c47495a213218f0a247cbc5f58c1f";
+    hash = "sha256-8eHiZyQzORvdZVgA0bgbmv50w+qhxcK2ItcvCjBJ0eE=";
   };
 
   nativeBuildInputs = [ glib nodePackages.typescript gjs ];
