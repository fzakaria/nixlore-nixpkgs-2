From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] libmbim: 1.28.2 -> 1.28.4
Date: Tue, 14 Mar 2023 18:39:06 +0000
Message-ID: <221200.patch.9eb7621cbb8d@nixpkgs.nixlore.dev>
In-Reply-To: <221200@nixpkgs.nixlore.dev>
References: <221200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221200/commits/9eb7621cbb8d0ae7a140c9516f99c6cbdc844095
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmbim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
index f9f15b683946..2a26b4dfad9f 100644
--- a/pkgs/development/libraries/libmbim/default.nix
+++ b/pkgs/development/libraries/libmbim/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libmbim";
-  version = "1.28.2";
+  version = "1.28.4";
 
   outputs = [ "out" "dev" "man" ];
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     owner = "mobile-broadband";
     repo = "libmbim";
     rev = version;
-    hash = "sha256-EtjUaSNBT1e/eeTX4oHzQolGrisbsGKBK8Cfl3rRQTQ=";
+    hash = "sha256-aaYjvJ2OMTzkUyqWCyHdmsKJ3VGqBmKQzb1DWK/1cPU=";
   };
 
   mesonFlags = [
