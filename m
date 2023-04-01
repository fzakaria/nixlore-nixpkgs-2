From: "Aroun Olorin" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] 8.8.6
Date: Sat, 01 Apr 2023 05:00:43 +0000
Message-ID: <224169.patch.8d67ec131eaf@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/8d67ec131eaf96588e74ac8a7828225a7f08c949
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/anylogic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index f01449c26e96..ad0ae8b86b0c 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -10,11 +10,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "anylogic-ple";
-  version = "8.8.2";
+  version = "8.8.6";
 
   src = fetchurl {
     url = "https://files.anylogic.com/${pname}-${version}.linux.x86_64.tgz.bin";
-    sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
+    hash = "sha256-4bmhD52/69lsfN5htpykKEYv+pxC49/fHVzJfsetIzw=";
   };
 
   nativeBuildInputs = [ copyDesktopItems makeWrapper ];
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    tail -n +374 $src > anylogic_extracted.tgz
+    tail -n +386 $src > anylogic_extracted.tgz
     tar zxf anylogic_extracted.tgz
     rm anylogic_extracted.tgz
     cd ./anylogic
