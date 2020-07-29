From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fixup whitespace
Date: Wed, 29 Jul 2020 12:47:14 +0000
Message-ID: <94170.patch.650abe440138@nixpkgs.nixlore.dev>
In-Reply-To: <94170@nixpkgs.nixlore.dev>
References: <94170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94170/commits/650abe440138c976a423cde753c0439742002a5b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index 7ab84b0ea8ea..03c16ace6557 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -13,10 +13,10 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ scons pkgconfig ];
-  
-  propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin 
+
+  propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin
     [ darwin.apple_sdk.frameworks.Cocoa ];
-  
+
   buildInputs = [ SDL2 lua fftwFloat zlib bzip2 curl ];
 
   installPhase = ''
