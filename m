From: "Evils" <evils.devils@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: use new domain name
Date: Tue, 19 Oct 2021 21:35:40 +0000
Message-ID: <142256.patch.e2ae6cc0f430@nixpkgs.nixlore.dev>
In-Reply-To: <142256@nixpkgs.nixlore.dev>
References: <142256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142256/commits/e2ae6cc0f430307d3ea7511aff44328fdc98e4f3
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as the old one is now no longer controlled by the kicad organization
---
 pkgs/applications/science/electronics/kicad/base.nix    | 2 +-
 pkgs/applications/science/electronics/kicad/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index d7398f39ec43..0b024d5c947e 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -183,7 +183,7 @@ stdenv.mkDerivation rec {
       Just the build products, optionally with the i18n linked in
       the libraries are passed via an env var in the wrapper, default.nix
     '';
-    homepage = "https://www.kicad-pcb.org/";
+    homepage = "https://www.kicad.org/";
     license = lib.licenses.agpl3;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 770b73c71244..9d7b1b7e5636 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -277,7 +277,7 @@ stdenv.mkDerivation rec {
     then "Open Source Electronics Design Automation suite"
     else "Open Source EDA suite, development build")
     + (if (!with3d) then ", without 3D models" else "");
-    homepage = "https://www.kicad-pcb.org/";
+    homepage = "https://www.kicad.org/";
     longDescription = ''
       KiCad is an open source software suite for Electronic Design Automation.
       The Programs handle Schematic Capture, and PCB Layout with Gerber output.
