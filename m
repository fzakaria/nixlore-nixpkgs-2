From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] filezilla: add wrapGAppsHook
Date: Sun, 13 Jun 2021 16:39:08 +0000
Message-ID: <126765.patch.e56ee06e99f7@nixpkgs.nixlore.dev>
In-Reply-To: <126765@nixpkgs.nixlore.dev>
References: <126765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126765/commits/e56ee06e99f7a4ff6089dba30736bca1ba063855
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves #122574
---
 pkgs/applications/networking/ftp/filezilla/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index df993625e6d1..25d1449258aa 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -11,6 +11,7 @@
 , pugixml
 , sqlite
 , tinyxml
+, wrapGAppsHook
 , wxGTK30-gtk3
 , xdg-utils
 }:
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     pugixml
     sqlite
     tinyxml
+    wrapGAppsHook
     wxGTK30-gtk3
     wxGTK30-gtk3.gtk
     xdg-utils
