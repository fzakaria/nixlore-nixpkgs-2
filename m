From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddnet: 17.0.1 -> 17.0.2
Date: Sun, 28 May 2023 15:09:40 +0000
Message-ID: <234636.patch.afc0839bfd1a@nixpkgs.nixlore.dev>
In-Reply-To: <234636@nixpkgs.nixlore.dev>
References: <234636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234636/commits/afc0839bfd1a39b4071dcbfde259016096f79ee6
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddnet.org/downloads/#17.0.2
---
 pkgs/games/ddnet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index c71219da3e04..ff1e9d43d53f 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -34,19 +34,19 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "17.0.1";
+  version = "17.0.2";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    hash = "sha256-QN4hjUBQFDfyNm/f8TqgrexUAoNtGY4tKC0JcQBL8i0=";
+    hash = "sha256-+k+QiRSFvaGhifN/SKf6bKtooRbnArV2M9o64X5GckE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     name = "${pname}-${version}";
     inherit src;
-    hash = "sha256-5Iwn8JSeOnAAXOt+QGcVx4b9WZ4Xe2aLjbiQUUnqJBQ=";
+    hash = "sha256-kbVHeavCIrLq9ImA2Z7H2O0NXNPjA+3qiba5LoADyG0=";
   };
 
   nativeBuildInputs = [
