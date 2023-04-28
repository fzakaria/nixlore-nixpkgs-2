From: "Maxim Ianoglo" <ianoglo.maxim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archi: 4.7.1 -> 5.0.2
Date: Fri, 28 Apr 2023 19:16:49 +0000
Message-ID: <228775.patch.ecebde75a479@nixpkgs.nixlore.dev>
In-Reply-To: <228775@nixpkgs.nixlore.dev>
References: <228775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228775/commits/ecebde75a47940898bcfcf3de0d6c6246ca90be0
X-GitHub-Login: dotNox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/archi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index c9a647d000a0..272a1b178f98 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "Archi";
-  version = "4.7.1";
+  version = "5.0.2";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
-        url = "https://www.archimatetool.com/downloads/archi/Archi-Linux64-${version}.tgz";
-        sha256 = "0sd57cfnh5q2p17sd86c8wgmqyipg29rz6iaa5brq8mwn8ps2fdw";
+        url = "https://www.archimatetool.com/downloads/archi.php?/5.0.2/Archi-Linux64-${version}.tgz";
+        sha256 = "de86a688d5c94ec8ec1e77b5ed045845546cc4b6ae25fa39aa8424cdfa3bb586";
       }
     else if stdenv.hostPlatform.system == "x86_64-darwin" then
       fetchzip {
