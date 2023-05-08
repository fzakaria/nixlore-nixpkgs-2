From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgp: 1.14.1 -> 1.15
Date: Mon, 08 May 2023 16:03:59 +0000
Message-ID: <230714.patch.a8b0a292b7f6@nixpkgs.nixlore.dev>
In-Reply-To: <230714@nixpkgs.nixlore.dev>
References: <230714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230714/commits/a8b0a292b7f6f9a7ccd1949c919ac9378f5eae53
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GPUOpen-Tools/radeon_gpu_profiler/releases/tag/v1.15
---
 pkgs/development/tools/rgp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index 6b80dae38a55..e4af78037a0d 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -19,15 +19,15 @@
 }:
 
 let
-  buildNum = "2023-02-15-1051";
+  buildNum = "2023-04-25-1075";
 in
 stdenv.mkDerivation {
   pname = "rgp";
-  version = "1.14.1";
+  version = "1.15";
 
   src = fetchurl {
     url = "https://gpuopen.com/download/radeon-developer-tool-suite/RadeonDeveloperToolSuite-${buildNum}.tgz";
-    hash = "sha256-1JxW6vXfOYDaCnHWEq8crjuu0QrUCwahm+ipOKVDQPA=";
+    hash = "sha256-sk7Z+fmcDsbnYSjf4H4ke2U1pKTh/p4fWRj+f5XX6LQ=";
   };
 
   nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
