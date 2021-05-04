From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfce4-clipman-plugin: 1.6.1 -> 1.6.2
Date: Tue, 04 May 2021 17:30:46 +0000
Message-ID: <121721.patch.42a024f149a4@nixpkgs.nixlore.dev>
In-Reply-To: <121721@nixpkgs.nixlore.dev>
References: <121721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121721/commits/42a024f149a43e27e9f0cb34834ff7c2584d5eaa
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xfce/panel-plugins/xfce4-clipman-plugin/default.nix  | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix
index 1f79e0ffb298..d4492948ac6d 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix
@@ -3,16 +3,11 @@
 mkXfceDerivation {
   category = "panel-plugins";
   pname = "xfce4-clipman-plugin";
-  version = "1.6.1";
-  sha256 = "03akijvry1n1fkziyvxwcksl4vy4lmnpgd5izjs8jai5sndhsszl";
+  version = "1.6.2";
+  sha256 = "0pm4pzq3imc0m09mg0zk6kwcn5yzdgiqgdbpws01q3xz58jmb4a6";
 
   buildInputs = [ libXtst libxfce4ui xfce4-panel xfconf ];
 
-  postPatch = ''
-    # exo-csource has been dropped from exo
-    substituteInPlace panel-plugin/Makefile.am --replace exo-csource xdt-csource
-  '';
-
   meta = {
     description = "Clipboard manager for Xfce panel";
   };
