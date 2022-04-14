From: "Bas Alberts" <bas@anti.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] remove trailing whitespace
Date: Thu, 14 Apr 2022 01:29:57 +0000
Message-ID: <168571.patch.907767736d5c@nixpkgs.nixlore.dev>
In-Reply-To: <168571@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571/commits/907767736d5c13cc02c5885ee501b33f9441ebc0
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/codeql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index 74791b81c7ff..f62091269f53 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   # needed until codeql/csharp/tools/linux64/libcoreclrtraceptprovider.so updates its liblttng-ust dependency from liblttng-ust.so.0 to liblttng-ust.so.1
   autoPatchelfIgnoreMissingDeps=true;
-  
+
   nativeBuildInputs = [
     zlib
     xorg.libX11
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     # resolve java home, so to be able to create databases, we want to make
     # sure that they point somewhere sane/usable since we can not autopatch
     # the codeql packaged java dist, but we DO want to patch the extractors
-    # as well as the builders which are ELF binaries for the most particle
+    # as well as the builders which are ELF binaries for the most part
 
     rm -rf $out/codeql/tools/linux64/java
     ln -s ${jdk11} $out/codeql/tools/linux64/java
