From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/minimal: remove environment.noXlibs true default
Date: Fri, 09 Dec 2022 15:10:53 +0000
Message-ID: <205318.patch.32dd0ac08aa7@nixpkgs.nixlore.dev>
In-Reply-To: <205318@nixpkgs.nixlore.dev>
References: <205318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205318/commits/32dd0ac08aa767e0a559d55a026075e4d380a6be
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/minimal.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index bd1b2b452189..d319d386f035 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -3,29 +3,25 @@
 
 { config, lib, ... }:
 
-with lib;
-
 {
-  environment.noXlibs = mkDefault true;
-
-  documentation.enable = mkDefault false;
+  documentation.enable = lib.mkDefault false;
 
-  documentation.doc.enable = mkDefault false;
+  documentation.doc.enable = lib.mkDefault false;
 
-  documentation.info.enable = mkDefault false;
+  documentation.info.enable = lib.mkDefault false;
 
-  documentation.man.enable = mkDefault false;
+  documentation.man.enable = lib.mkDefault false;
 
-  documentation.nixos.enable = mkDefault false;
+  documentation.nixos.enable = lib.mkDefault false;
 
-  programs.command-not-found.enable = mkDefault false;
+  programs.command-not-found.enable = lib.mkDefault false;
 
-  services.logrotate.enable = mkDefault false;
+  services.logrotate.enable = lib.mkDefault false;
 
-  services.udisks2.enable = mkDefault false;
+  services.udisks2.enable = lib.mkDefault false;
 
-  xdg.autostart.enable = mkDefault false;
-  xdg.icons.enable = mkDefault false;
-  xdg.mime.enable = mkDefault false;
-  xdg.sounds.enable = mkDefault false;
+  xdg.autostart.enable = lib.mkDefault false;
+  xdg.icons.enable = lib.mkDefault false;
+  xdg.mime.enable = lib.mkDefault false;
+  xdg.sounds.enable = lib.mkDefault false;
 }
