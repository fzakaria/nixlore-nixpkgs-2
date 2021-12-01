From: "genofire" <geno+dev@fireorbit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fractal: v4 -> v5-alpha
Date: Wed, 01 Dec 2021 02:16:26 +0000
Message-ID: <148088.patch.436b0035e07f@nixpkgs.nixlore.dev>
In-Reply-To: <148088@nixpkgs.nixlore.dev>
References: <148088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148088/commits/436b0035e07f8ff1d4639f70f89eafd41f158447
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/fractal/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
index d957daced26d..bf7782e75bba 100644
--- a/pkgs/applications/networking/instant-messengers/fractal/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fractal/default.nix
@@ -23,20 +23,20 @@
 
 stdenv.mkDerivation rec {
   pname = "fractal";
-  version = "4.4.0";
+  version = "5.0.0-alpha-2022-05-31";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "fractal";
-    rev = version;
+    rev = "bbd5cef8cc82aeb395bf5445b9000a7fb350964f";
     sha256 = "DSNVd9YvI7Dd3s3+M0+wE594tmL1yPNMnD1W9wLhSuw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-xim5sOzeXJjRXbTOg2Gk/LHU0LioiyMK5nSr1LwMPjc=";
+    hash = "sha256-T9TdpqD+9z0AkMV4qv1Nyaai7iwT2QW5pcs7bAho9wM=";
   };
 
   nativeBuildInputs = [
