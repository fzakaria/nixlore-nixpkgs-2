From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome.gnome-desktop: set gnome_distributor
Date: Sun, 19 Dec 2021 19:07:40 +0000
Message-ID: <151356.patch.acb62658663b@nixpkgs.nixlore.dev>
In-Reply-To: <151356@nixpkgs.nixlore.dev>
References: <151356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151356/commits/acb62658663bf60255d0c687da87b928c85fe00f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arch sets this to "Arch Linux"
openSUSE to "openSUSE"
---
 pkgs/desktops/gnome/core/gnome-desktop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome/core/gnome-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-desktop/default.nix
index 843f92a3b002..b67a057fa3a4 100644
--- a/pkgs/desktops/gnome/core/gnome-desktop/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-desktop/default.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation rec {
     "-Dgtk_doc=true"
     "-Ddesktop_docs=false"
     "-Ddate_in_gnome_version=false"
+    "-Dgnome_distributor=NixOS"
   ];
 
   separateDebugInfo = stdenv.isLinux;
