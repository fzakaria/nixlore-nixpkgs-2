From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfx86exts: 0.5.0 -> unstable-2023-04-20
Date: Wed, 26 Apr 2023 14:50:18 +0000
Message-ID: <228338.patch.4fcb41736e4d@nixpkgs.nixlore.dev>
In-Reply-To: <228338@nixpkgs.nixlore.dev>
References: <228338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228338/commits/4fcb41736e4d3cf80cad154cfcb1d67dcb9b683b
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/elfx86exts/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/elfx86exts/default.nix b/pkgs/applications/misc/elfx86exts/default.nix
index 237b9708a9bb..cf0711ca64e8 100644
--- a/pkgs/applications/misc/elfx86exts/default.nix
+++ b/pkgs/applications/misc/elfx86exts/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "elfx86exts";
-  version = "0.5.0";
+  version = "unstable-2023-04-20";
 
   src = fetchFromGitHub {
     owner = "pkgw";
     repo = pname;
-    rev = "${pname}@${version}";
-    sha256 = "sha256-SDBs5/jEvoKEVKCHQLz2z+CZSSmESP7LoIITRN4qJWA=";
+    rev = "26bf98cf1fc773196e594c48bfe808d7151076f6";
+    hash = "sha256-xNmaKGbMN92CPIQQRbdmeePk5Wt9XcIsB/2vbk5NJzg=";
   };
 
-  cargoSha256 = "sha256-fYtFRdH6U8uWshdD1Pb1baE8slo6qajx10tDK3Ukknw=";
+  cargoHash = "sha256-NH7QK8a+ndhZGlLa3gWlnQdBQil1pi2AAi5TtFgkVf0=";
 
   meta = with lib; {
     description = "Decode x86 binaries and print out which instruction set extensions they use.";
