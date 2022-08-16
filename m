From: "Nipe Setiawan Harefa" <nipeharefa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golang: 1.18.4 -> 1.18.5
Date: Tue, 16 Aug 2022 05:54:06 +0000
Message-ID: <186900.patch.8a39b77367c9@nixpkgs.nixlore.dev>
In-Reply-To: <186900@nixpkgs.nixlore.dev>
References: <186900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186900/commits/8a39b77367c9d7464a7cc7430bbfeed5ae02c034
X-GitHub-Login: nipeharefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index 489ed133c611..07f60345a115 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -56,11 +56,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.18.4";
+  version = "1.18.5";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${version}.src.tar.gz";
-    sha256 = "sha256-RSWqaw487LV4RfQGCnB1qvyat1K7e2tM+KIS1DB44eQ=";
+    sha256 = "sha256-mSDTMGoaxTbN0seW1ss8VLxVnCJvw8w5wy8eC9f1DSo=";
   };
 
   strictDeps = true;
