From: "Laurens M" <118958751+basedtheorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperwm: 44.3.0 -> 44.3.1
Date: Mon, 03 Jul 2023 10:25:03 +0000
Message-ID: <241254.patch.775fb11a2568@nixpkgs.nixlore.dev>
In-Reply-To: <241254@nixpkgs.nixlore.dev>
References: <241254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241254/commits/775fb11a2568e69b6333cd4eb5fea83dd25fd8d2
X-GitHub-Login: need-4-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Release notes:](https://github.com/paperwm/PaperWM/releases/tag/v44.3.1)

"FIX: hold notifications when current window is fullscreen (Notifications are then shown when the window is un-fullscreened)"
---
 pkgs/desktops/gnome/extensions/paperwm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/paperwm/default.nix b/pkgs/desktops/gnome/extensions/paperwm/default.nix
index 7404b90082a1..6b3a9ccf5454 100644
--- a/pkgs/desktops/gnome/extensions/paperwm/default.nix
+++ b/pkgs/desktops/gnome/extensions/paperwm/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell-extension-paperwm";
-  version = "44.3.0";
+  version = "44.3.1";
 
   src = fetchFromGitHub {
     owner = "paperwm";
     repo = "PaperWM";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zVxsfoIMTBhd2eXI+mP3FWe68UGiCIh+5RsXBKk16jE=";
+    hash = "sha256-QTeUbhqHi1fMhw5cgT5S6JGgDaPhBuMwn4nRcp7mSMU=";
   };
 
   dontConfigure = true;
