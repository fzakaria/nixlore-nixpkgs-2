From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] gnuradioPackages.bladeRF: fix version date
Date: Fri, 07 Aug 2026 01:27:25 +0000
Message-ID: <550063.patch.17f831b7762a@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/17f831b7762aaffcc2297cb97c60331c68db9489
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nuand/gr-bladeRF/commit/27de2898dbee75d55c61f541315e3853e602e526 was made at 2023-11-29
---
 pkgs/development/gnuradio-modules/bladeRF/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/gnuradio-modules/bladeRF/default.nix b/pkgs/development/gnuradio-modules/bladeRF/default.nix
index 406fee83202e..771fc3f68994 100644
--- a/pkgs/development/gnuradio-modules/bladeRF/default.nix
+++ b/pkgs/development/gnuradio-modules/bladeRF/default.nix
@@ -17,7 +17,7 @@
 
 mkDerivation {
   pname = "gr-bladeRF";
-  version = "0-unstable-2023-11-20";
+  version = "0-unstable-2023-11-29";
 
   src = fetchFromGitHub {
     owner = "Nuand";
