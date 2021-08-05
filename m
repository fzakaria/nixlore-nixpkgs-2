From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] cleanup dht package
Date: Thu, 05 Aug 2021 20:21:47 +0000
Message-ID: <132819.patch.1da854318937@nixpkgs.nixlore.dev>
In-Reply-To: <132819@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819/commits/1da8543189374f1e8324653fe6ed3bfcf4b23413
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dht/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/dht/default.nix b/pkgs/development/libraries/dht/default.nix
index 096a79737f16..c3edd457c202 100644
--- a/pkgs/development/libraries/dht/default.nix
+++ b/pkgs/development/libraries/dht/default.nix
@@ -19,12 +19,6 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  #installPhase = ''
-  #  mkdir -p $out/lib $out/include/dht
-  #  cp dht.a dht.so $out/lib/
-  #  cp *.h $out/include/dht/
-  #'';
-
   meta = with lib; {
     description = " BitTorrent DHT library ";
     homepage = "https://github.com/transmission/dht";
