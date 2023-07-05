From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gedit: Remove maintainers
Date: Wed, 05 Jul 2023 01:09:57 +0000
Message-ID: <241583.patch.1f978aa399fc@nixpkgs.nixlore.dev>
In-Reply-To: <241583@nixpkgs.nixlore.dev>
References: <241583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241583/commits/1f978aa399fc86c148e5b6073cf45062965cd2fa
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GNOME team should focus on official apps.
---
 pkgs/applications/editors/gedit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/gedit/default.nix b/pkgs/applications/editors/gedit/default.nix
index 3d79656d2582..a7afca46ee6c 100644
--- a/pkgs/applications/editors/gedit/default.nix
+++ b/pkgs/applications/editors/gedit/default.nix
@@ -91,8 +91,8 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://wiki.gnome.org/Apps/Gedit";
-    description = "Official text editor of the GNOME desktop environment";
-    maintainers = teams.gnome.members;
+    description = "Former GNOME text editor";
+    maintainers = [ ];
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
   };
