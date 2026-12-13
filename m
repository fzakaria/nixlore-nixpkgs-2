From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.34.0 -> 1.36.0.dev90062921
Date: Sun, 13 Dec 2026 13:38:00 +0000
Message-ID: <601860.patch.8958869a066b@nixpkgs.nixlore.dev>
In-Reply-To: <601860@nixpkgs.nixlore.dev>
References: <601860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601860/commits/8958869a066bb4a1b3fc736df39c293578acedf7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cudnn-frontend/compare/v1.34.0...v1.36.0.dev90062921

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.36.0.dev90062921
---
 .../cuda-modules/packages/cudnn-frontend/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index f29e81e8a8ae..5e9a1a030d5a 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.34.0";
+  version = "1.36.0.dev90062921";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SSerRbEFy+f1Z5sMY3XOgwnjmtv1iOo0VIEiXSnSAyA=";
+    hash = "sha256-1wWT14+oleB2cfwg8+MVas0C/pcbeV89/PN5awrWrbw=";
   };
 
   # nlohmann_json should be the only vendored dependency.
