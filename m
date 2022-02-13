From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: 1.14.0 -> 1.15.0
Date: Sun, 13 Feb 2022 17:01:25 +0000
Message-ID: <159866.patch.cd2bc9ffba3b@nixpkgs.nixlore.dev>
In-Reply-To: <159866@nixpkgs.nixlore.dev>
References: <159866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159866/commits/cd2bc9ffba3be45b66b5b6bdffae85bab6453dcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index 1d3f6b3b9f61..2d5846166215 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -40,11 +40,11 @@
 
 stdenv.mkDerivation rec {
   pname = "unbound";
-  version = "1.14.0";
+  version = "1.15.0";
 
   src = fetchurl {
     url = "https://nlnetlabs.nl/downloads/unbound/unbound-${version}.tar.gz";
-    sha256 = "sha256-bvkcvwLVKZ6rOTKMCFc5Pee0iFov5yM93+PBJP9aicg=";
+    sha256 = "sha256-pIDcbIk3RHuY0WH+kR/8ds+v+i2hh4h4ExToEznxEm8=";
   };
 
   outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
