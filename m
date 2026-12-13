From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anubis: 1.28.2 -> 1.29.0
Date: Sun, 13 Dec 2026 17:51:27 +0000
Message-ID: <601947.patch.84012dfeece4@nixpkgs.nixlore.dev>
In-Reply-To: <601947@nixpkgs.nixlore.dev>
References: <601947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601947/commits/84012dfeece4152b309b4fa67646b457ab8b095c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TecharoHQ/anubis/compare/v1.28.2...v1.29.0

Changelog: https://github.com/TecharoHQ/anubis/releases/tag/v1.29.0
(cherry picked from commit 46d3b03a95306349d263d2d1e1030da0eed4ca08)
---
 pkgs/by-name/an/anubis/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 4ba25b51980b..515165e44b5d 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -19,26 +19,26 @@
 
 buildGo127Module (finalAttrs: {
   pname = "anubis";
-  version = "1.28.2";
+  version = "1.29.0";
 
   src = fetchFromGitHub {
     owner = "TecharoHQ";
     repo = "anubis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gDbAbOsOPEaMhYFUnMmfKn1ZbiCzVfcUxTJhwd4le6k=";
+    hash = "sha256-3a9KoaYOHsZvj+j5AsHt81g+3oz2UabJnyCzHWdHgNc=";
   };
 
-  vendorHash = "sha256-Jr+VUUU7FF0IksS8xPYzLgpFSj4BW0TVYEFiY5Fr1WI=";
+  vendorHash = "sha256-6zQRU3/xIRVzMGBeisQ035NzVPWQBFK+jW09t6KOfTY=";
 
   npmDeps = fetchNpmDeps {
     name = "anubis-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-3PV9tbqbOJCCOUa5YC74Dv418ViUvigAKPa6NkBhKZc=";
+    hash = "sha256-N0R2wLcAiWKDiShS6yeRG2F/TrgPROnq4CxarwqFDWM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-T0lZQyAJLFKrR2kQ2i/WHN15APlEwQ3jBP1w/GUYmuA=";
+    hash = "sha256-UkIOcsGIZgvBc9Idt3C+ysKXNBQztlNo9vEao6EvJGY=";
   };
 
   nativeBuildInputs = [
