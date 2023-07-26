From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add more compressMimeTypes
Date: Wed, 26 Jul 2023 07:49:24 +0000
Message-ID: <245500.patch.bd061940d3d4@nixpkgs.nixlore.dev>
In-Reply-To: <245500@nixpkgs.nixlore.dev>
References: <245500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245500/commits/bd061940d3d4bca44f216b604201ccf83b42a687
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e87159ba99c7..2d71ccda2b13 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -35,10 +35,13 @@ let
   compressMimeTypes = [
     "application/atom+xml"
     "application/geo+json"
+    "application/javascript"
+    "application/x-javascript"
     "application/json"
     "application/ld+json"
     "application/manifest+json"
     "application/rdf+xml"
+    "application/rss+xml"
     "application/vnd.ms-fontobject"
     "application/wasm"
     "application/x-rss+xml"
@@ -47,11 +50,13 @@ let
     "application/xliff+xml"
     "application/xml"
     "font/collection"
+    "font/eot"
     "font/otf"
     "font/ttf"
     "image/bmp"
     "image/svg+xml"
     "image/vnd.microsoft.icon"
+    "image/x-icon"
     "text/cache-manifest"
     "text/calendar"
     "text/css"
@@ -64,6 +69,7 @@ let
     "text/vtt"
     "text/x-component"
     "text/xml"
+    "text/x-cross-domain-policy"
   ];
 
   defaultFastcgiParams = {
