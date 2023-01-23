From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] pkg-config-data.json: Remove m and pthread
Date: Mon, 23 Jan 2023 17:17:30 +0000
Message-ID: <212282.patch.974d331e1431@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282/commits/974d331e14318ba27a37874763db0bf32162f1aa
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These aren't actually pkg-config packages, but packages that
happen to be in cabal2nix's mapping for cabal reasons. They do not
belong in this file.
---
 pkgs/top-level/pkg-config/pkg-config-data.json | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index ba8d6e7b821e..61ed9098b919 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -633,9 +633,6 @@
         "zeromq"
       ]
     },
-    "m": {
-      "attrPath": null
-    },
     "menu": {
       "attrPath": [
         "ncurses"
@@ -761,9 +758,6 @@
         "poppler_gi"
       ]
     },
-    "pthread": {
-      "attrPath": null
-    },
     "python": {
       "attrPath": [
         "python3"
