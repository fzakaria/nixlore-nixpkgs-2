From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhdhomerun: 20220303 -> 20221031
Date: Mon, 28 Nov 2022 19:10:13 +0000
Message-ID: <203493.patch.4e5a1f19690f@nixpkgs.nixlore.dev>
In-Reply-To: <203493@nixpkgs.nixlore.dev>
References: <203493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203493/commits/4e5a1f19690fd51841f3a790032115c8a0b316e3
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libhdhomerun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libhdhomerun/default.nix b/pkgs/development/libraries/libhdhomerun/default.nix
index 0c84cb7e0b18..2d787a6875aa 100644
--- a/pkgs/development/libraries/libhdhomerun/default.nix
+++ b/pkgs/development/libraries/libhdhomerun/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libhdhomerun";
-  version = "20220303";
+  version = "20221031";
 
   src = fetchurl {
     url = "https://download.silicondust.com/hdhomerun/libhdhomerun_${version}.tgz";
-    sha256 = "sha256-HlT/78LUiTkRUB2jHmYrnQY+bBiv4stcZlMyUnelSpc=";
+    sha256 = "0pr3g26hcb9kxg3p6in7w13b0263m1vadl973lsmp94bf4nzr5kx";
   };
 
   patchPhase = lib.optionalString stdenv.isDarwin ''
