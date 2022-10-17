From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gnome.gnome-tweaks: Drop libsoup dependency
Date: Mon, 17 Oct 2022 04:26:30 +0000
Message-ID: <196351.patch.4db165bd2f32@nixpkgs.nixlore.dev>
In-Reply-To: <196351@nixpkgs.nixlore.dev>
References: <196351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196351/commits/4db165bd2f32e1d346dee3bcd1fe583189e45613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not actually used:
https://gitlab.gnome.org/GNOME/gnome-tweaks/-/issues/407
---
 pkgs/desktops/gnome/misc/gnome-tweaks/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix b/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix
index 5643741aceb4..efad1cc14db4 100644
--- a/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix
+++ b/pkgs/desktops/gnome/misc/gnome-tweaks/default.nix
@@ -13,7 +13,6 @@
 , itstool
 , libhandy
 , libnotify
-, libsoup
 , libxml2
 , pkg-config
 , python3Packages
@@ -54,7 +53,6 @@ python3Packages.buildPythonApplication rec {
     gtk3
     libhandy
     libnotify
-    libsoup
   ];
 
   pythonPath = with python3Packages; [
