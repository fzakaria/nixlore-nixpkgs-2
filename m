From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: 2.38.0 -> 2.39.0
Date: Sun, 13 Dec 2026 22:49:14 +0000
Message-ID: <602104.patch.be82490ba326@nixpkgs.nixlore.dev>
In-Reply-To: <602104@nixpkgs.nixlore.dev>
References: <602104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602104/commits/be82490ba3261fd69a48f8bd8c9dea13e734f42b
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/client.nix  | 2 +-
 pkgs/by-name/au/audiobookshelf/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index 75deac2af3ed..30d8d6e39dc5 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
 
   sourceRoot = "${src.name}/client";
 
-  npmDepsHash = "sha256-mx2THzujOqlHtQhX4xYOguDiL7ld6oQMWyTOaYyvw6A=";
+  npmDepsHash = "sha256-JcONKjgoReajl4KqrnjzTj5WMYdu4s6dGka274Kq51o=";
 
   env.ROUTER_BASE_PATH = routerBasePath;
 
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 96e8e348a994..a8ed4c307d26 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -18,16 +18,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "audiobookshelf";
-  version = "2.38.0";
+  version = "2.39.0";
 
   src = fetchFromGitHub {
     owner = "advplyr";
     repo = "audiobookshelf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A7kJ2P0v/CplAZVt1O9BdEWLiZOTf8RKTrD7vMMSOaM=";
+    hash = "sha256-PWKUSexL/SkPNxjXOaGNC2cYFQtKuCfG2ArwczHqim4=";
   };
 
-  npmDepsHash = "sha256-wM/l/CUcf7ajyHG623VpJlte68I/6Vhwbr4L90K+ORM=";
+  npmDepsHash = "sha256-llnLOD3FUIduE27J0pND3jIimwNI0oHfxOK06EaWYCc=";
 
   nodejs = nodejs_24;
 
