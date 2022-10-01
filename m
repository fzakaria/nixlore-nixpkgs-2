From: "Wanja Hentze" <wanja.hentze@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: 202202 -> 202205
Date: Sat, 01 Oct 2022 17:34:15 +0000
Message-ID: <193953.patch.5943306c3e61@nixpkgs.nixlore.dev>
In-Reply-To: <193953@nixpkgs.nixlore.dev>
References: <193953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193953/commits/5943306c3e61c9abe773deeeb2161976428dec8b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/tianocore/edk2/releases/tag/edk2-stable202205
fixes https://nvd.nist.gov/vuln/detail/CVE-2021-38578.

(cherry picked from commit 131105df1df06729c05bef3e812dbe083273a5a2)
---
 pkgs/development/compilers/edk2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 47ea90482b6d..93c48e48c910 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -33,7 +33,7 @@ buildType = if stdenv.isDarwin then
 
 edk2 = buildStdenv.mkDerivation {
   pname = "edk2";
-  version = "202202";
+  version = "202205";
 
   # submodules
   src = fetchFromGitHub {
@@ -41,7 +41,7 @@ edk2 = buildStdenv.mkDerivation {
     repo = "edk2";
     rev = "edk2-stable${edk2.version}";
     fetchSubmodules = true;
-    sha256 = "0srmhi6c27n5vyl01nhh0fq8k4vngbwn79siyjvcacjbj2ivhh8d";
+    sha256 = "sha256-5V3gXZoePxRVL0miV/ku/HILT7d06E8UI28XRx8vZjA=";
   };
 
   buildInputs = [ libuuid pythonEnv ];
