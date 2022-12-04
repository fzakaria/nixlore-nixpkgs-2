From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] storcli: 7.2106.00 -> 7.2309.00
Date: Sun, 04 Dec 2022 17:43:32 +0000
Message-ID: <204511.patch.51b1d732d4e4@nixpkgs.nixlore.dev>
In-Reply-To: <204511@nixpkgs.nixlore.dev>
References: <204511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204511/commits/51b1d732d4e4b38ccedfa8d9a2451778a996963a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1c9caa2745a7b1e56d76cd1504b20618b43066f)
---
 pkgs/tools/misc/storcli/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/storcli/default.nix b/pkgs/tools/misc/storcli/default.nix
index 03300f46f8c0..f09d1c4ff5bb 100644
--- a/pkgs/tools/misc/storcli/default.nix
+++ b/pkgs/tools/misc/storcli/default.nix
@@ -4,13 +4,14 @@
 , rpmextract
 , unzip
 }:
+
 stdenvNoCC.mkDerivation rec {
   pname = "storcli";
-  version = "7.2106.00";
+  version = "7.2309.00";
 
   src = fetchurl {
-    url = "https://docs.broadcom.com/docs-and-downloads/raid-controllers/raid-controllers-common-files/00${version}00.0000_Unified_StorCLI.zip";
-    sha256 = "sha256-sRMpNXCdcysliVQwRE/1yAeU/cp+y0f2F8BPiWyotxQ=";
+    url = "https://docs.broadcom.com/docs-and-downloads/raid-controllers/raid-controllers-common-files/Unified_storcli_all_os_${version}00.0000.zip";
+    sha256 = "sha256-b98+drI83ddXMOpo6HnTDf75jr83JVIpAwEGjLesmVo=";
   };
 
   nativeBuildInputs = [ rpmextract unzip ];
