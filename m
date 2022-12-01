From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redmine: add missing lib.mdDoc
Date: Thu, 01 Dec 2022 16:14:08 +0000
Message-ID: <203952.patch.71d0e9aeadb7@nixpkgs.nixlore.dev>
In-Reply-To: <203952@nixpkgs.nixlore.dev>
References: <203952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203952/commits/71d0e9aeadb77fd99ff498d22b8d4884d9f309a6
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 2fe6a1788f57..58a595b5c76f 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -211,49 +211,49 @@ in
         subversion = mkOption {
           type = types.bool;
           default = false;
-          description = "Subversion integration.";
+          description = lib.mdDoc "Subversion integration.";
         };
 
         mercurial = mkOption {
           type = types.bool;
           default = false;
-          description = "Mercurial integration.";
+          description = lib.mdDoc "Mercurial integration.";
         };
 
         git = mkOption {
           type = types.bool;
           default = false;
-          description = "git integration.";
+          description = lib.mdDoc "git integration.";
         };
 
         cvs = mkOption {
           type = types.bool;
           default = false;
-          description = "cvs integration.";
+          description = lib.mdDoc "cvs integration.";
         };
 
         breezy = mkOption {
           type = types.bool;
           default = false;
-          description = "bazaar integration.";
+          description = lib.mdDoc "bazaar integration.";
         };
 
         imagemagick = mkOption {
           type = types.bool;
           default = false;
-          description = "Allows exporting Gant diagrams as PNG.";
+          description = lib.mdDoc "Allows exporting Gant diagrams as PNG.";
         };
 
         ghostscript = mkOption {
           type = types.bool;
           default = false;
-          description = "Allows exporting Gant diagrams as PDF.";
+          description = lib.mdDoc "Allows exporting Gant diagrams as PDF.";
         };
 
         minimagick_font_path = mkOption {
           type = types.str;
           default = "";
-          description = "";
+          description = lib.mdDoc "MiniMagick font path";
           example = "/run/current-system/sw/share/X11/fonts/LiberationSans-Regular.ttf";
         };
       };
