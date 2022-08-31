From: =?utf-8?q?Michal_Min=C3=A1=C5=99?= <mm@michojel.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pano: removed libdga from XDG_DATA_DIRS
Date: Wed, 31 Aug 2022 09:41:47 +0000
Message-ID: <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091/commits/80c746afb20380de354223693cd640154e5a4016
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it is a standard path

Signed-off-by: Michal Minář <mm@michojel.cz>
---
 pkgs/desktops/gnome/extensions/pano/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
index ddfe2b17b51b..752886eca7d4 100644
--- a/pkgs/desktops/gnome/extensions/pano/default.nix
+++ b/pkgs/desktops/gnome/extensions/pano/default.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation rec {
       dataDirPaths = lib.concatStringsSep ":" [
         "${gnome.gnome-shell}/share/gnome-shell"
         "${gnome.mutter}/lib/mutter-10"
-        "${libgda}/share/gir-1.0"
       ];
     in
     ''
