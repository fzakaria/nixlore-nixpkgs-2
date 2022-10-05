From: "Jan Stranik" <jan@stranik.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/libraries/libcoro/default.nix
Date: Wed, 05 Oct 2022 23:42:36 +0000
Message-ID: <194669.patch.d5c10a1b7dce@nixpkgs.nixlore.dev>
In-Reply-To: <194669@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669/commits/d5c10a1b7dceab875d67bbcac68bd0bf526f52a2
X-GitHub-Login: jstranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: applePrincess <appleprincess@appleprincess.io>
---
 pkgs/development/libraries/libcoro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcoro/default.nix b/pkgs/development/libraries/libcoro/default.nix
index 02933221f399..515676fc3ed9 100644
--- a/pkgs/development/libraries/libcoro/default.nix
+++ b/pkgs/development/libraries/libcoro/default.nix
@@ -22,9 +22,9 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ cmake  ];
+  nativeBuildInputs = [ cmake ];
 
-  propagatedBuildInputs = [ c-ares openssl.dev tl-expected];
+  propagatedBuildInputs = [ c-ares openssl.dev tl-expected ];
   #buildInputs = [ openssl.dev ];
   #patches = [ ./cmake_install.patch ];
   #patchFlags = [ "-p2" ];
