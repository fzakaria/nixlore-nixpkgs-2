From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.ristretto: 0.11.0 -> 0.12.0
Date: Tue, 02 Nov 2021 22:23:24 +0000
Message-ID: <144292.patch.9e6f9e0697c7@nixpkgs.nixlore.dev>
In-Reply-To: <144292@nixpkgs.nixlore.dev>
References: <144292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144292/commits/9e6f9e0697c77b9e45724e3cf2a283df043456ec
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/ristretto/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/ristretto/default.nix b/pkgs/desktops/xfce/applications/ristretto/default.nix
index d938dc8a5282..c8b8f162da5d 100644
--- a/pkgs/desktops/xfce/applications/ristretto/default.nix
+++ b/pkgs/desktops/xfce/applications/ristretto/default.nix
@@ -4,12 +4,14 @@
 mkXfceDerivation {
   category = "apps";
   pname = "ristretto";
-  version = "0.11.0";
+  version = "0.12.0";
 
-  sha256 = "sha256-7hVoQ2cgWTTWMch9CSliAhRDh3qKrMzUaZeaN40l1x4=";
+  sha256 = "sha256-vf9OczDHG6iAd10BgbwfFG7uHBn3JnNT6AB/WGk40C8=";
 
   buildInputs = [ glib gtk3 libexif libxfce4ui libxfce4util xfconf ];
 
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
   meta = {
     description = "A fast and lightweight picture-viewer for the Xfce desktop environment";
   };
