From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nixos/*: remove <productname>
Date: Mon, 15 Aug 2022 05:52:03 +0000
Message-ID: <186754.patch.f6600c7aca8c@nixpkgs.nixlore.dev>
In-Reply-To: <186754@nixpkgs.nixlore.dev>
References: <186754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186754/commits/f6600c7aca8c3425ab437047280c34d9acc3c567
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no change to the rendered output, and we can't properly represent this
in markdown anyway.
---
 nixos/modules/services/misc/geoipupdate.nix   | 9 +++------
 nixos/modules/services/web-apps/discourse.nix | 4 +---
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
index c2007f25fb34..041099ce5106 100644
--- a/nixos/modules/services/misc/geoipupdate.nix
+++ b/nixos/modules/services/misc/geoipupdate.nix
@@ -12,8 +12,7 @@ in
   options = {
     services.geoipupdate = {
       enable = lib.mkEnableOption ''
-        periodic downloading of GeoIP databases using
-        <productname>geoipupdate</productname>.
+        periodic downloading of GeoIP databases using geoipupdate.
       '';
 
       interval = lib.mkOption {
@@ -37,8 +36,7 @@ in
           }
         '';
         description = ''
-          <productname>geoipupdate</productname> configuration
-          options. See
+          geoipupdate configuration options. See
           <link xlink:href="https://github.com/maxmind/geoipupdate/blob/main/doc/GeoIP.conf.md"/>
           for a full list of available options.
 
@@ -86,8 +84,7 @@ in
             LicenseKey = lib.mkOption {
               type = with lib.types; either path (attrsOf path);
               description = ''
-                A file containing the
-                <productname>MaxMind</productname> license key.
+                A file containing the MaxMind license key.
 
                 Always handled as a secret whether the value is
                 wrapped in a <literal>{ _secret = ...; }</literal>
diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index 20ad653429a5..0419c6ae113b 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -495,9 +495,7 @@ in
           ];
         '';
         description = ''
-          Plugins to install as part of
-          <productname>Discourse</productname>, expressed as a list of
-          derivations.
+          Plugins to install as part of Discourse, expressed as a list of derivations.
         '';
       };
 
