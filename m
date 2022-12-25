From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.thunar: 4.18.0 -> 4.18.1
Date: Sun, 25 Dec 2022 11:31:39 +0000
Message-ID: <207671.patch.a16918ebf4e1@nixpkgs.nixlore.dev>
In-Reply-To: <207671@nixpkgs.nixlore.dev>
References: <207671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207671/commits/a16918ebf4e196be8cb9a6fe8555cd33c602f8a6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/thunar/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index 2a6878fbf76d..c64a69603186 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -21,9 +21,9 @@
 let unwrapped = mkXfceDerivation {
   category = "xfce";
   pname = "thunar";
-  version = "4.18.0";
+  version = "4.18.1";
 
-  sha256 = "sha256-vsc5vEdyYEtpKktBiIRayZl7MjHrxKzL7iwzvBCAqG0=";
+  sha256 = "sha256-n624TZGygFrOjkQ9fUVJUetRV8JDXYSg89tOHm4Va+M=";
 
   nativeBuildInputs = [
     docbook_xsl
@@ -46,8 +46,6 @@ let unwrapped = mkXfceDerivation {
 
   configureFlags = [ "--with-custom-thunarx-dirs-enabled" ];
 
-  NIX_CFLAGS_COMPILE = "-I${libxfce4ui.dev}/include/xfce4";
-
   # the desktop file … is in an insecure location»
   # which pops up when invoking desktop files that are
   # symlinks to the /nix/store
