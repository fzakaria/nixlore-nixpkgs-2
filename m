From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] forgejo: 1.19.0-2 -> 1.19.0-3
Date: Mon, 18 Jul 2022 14:39:40 +0000
Message-ID: <181959.patch.2b5c21e3f4bf@nixpkgs.nixlore.dev>
In-Reply-To: <181959@nixpkgs.nixlore.dev>
References: <181959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181959/commits/2b5c21e3f4bfd81b6b9d3fe4c21e1c56b5ba1844
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/src/commit/4c132e77ea2cba9a1161f4cfc18b82b9e2e1b35f/RELEASE-NOTES.md#1-19-0-3
---
 pkgs/applications/version-management/forgejo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index c6164f5251b3..25cce789bc88 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -25,11 +25,11 @@
 
 buildGoModule rec {
   pname = "forgejo";
-  version = "1.19.0-2";
+  version = "1.19.0-3";
 
   src = fetchurl {
     url = "https://codeberg.org/forgejo/forgejo/releases/download/v${version}/forgejo-src-${version}.tar.gz";
-    hash = "sha256-neDIT+V3qHR8xgP4iy4TJQ6PCWO3svpSA7FLCacQSMI=";
+    hash = "sha256-u27DDw3JUtVJ2nvkKfaGzpYP8bpRnwc1LUVra8Epkjc=";
   };
 
   vendorHash = null;
