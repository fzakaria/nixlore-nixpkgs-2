From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xz: 5.8.4 -> 5.8.5
Date: Sun, 13 Dec 2026 16:29:25 +0000
Message-ID: <601919.patch.8398afe282c3@nixpkgs.nixlore.dev>
In-Reply-To: <601919@nixpkgs.nixlore.dev>
References: <601919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601919/commits/8398afe282c3d802cb8b9413e1f012f133eb51c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/tukaani-project/xz/releases/tag/v5.8.5
diff: https://github.com/tukaani-project/xz/compare/v5.8.4...v5.8.5

Fixes: GHSA-vhhh-g38j-pr8q, GHSA-6237-3fq8-r2hg, GHSA-jvh7-x64f-69mg
(cherry picked from commit d84688b7dd8a90b5a3e9511e107eec24faec6fe5)
---
 pkgs/tools/compression/xz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
index c0f3c823d42d..ba848be8d745 100644
--- a/pkgs/tools/compression/xz/default.nix
+++ b/pkgs/tools/compression/xz/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xz";
-  version = "5.8.4";
+  version = "5.8.5";
 
   src = fetchurl {
     url =
       with finalAttrs;
       "https://github.com/tukaani-project/xz/releases/download/v${version}/xz-${version}.tar.xz";
-    hash = "sha256-TOJAOP1CIeDRO8Gi3npNtW6QuSs791Mh9sFL5z9l3ks=";
+    hash = "sha256-dTsz0gNx/Adl4gJ2Pvd3EACyVfywtzlRz4wrqoa+R9I=";
   };
 
   strictDeps = true;
