From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segyio: removing unused input
Date: Sat, 06 May 2023 14:20:08 +0000
Message-ID: <230343.patch.c59c3930135b@nixpkgs.nixlore.dev>
In-Reply-To: <230343@nixpkgs.nixlore.dev>
References: <230343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230343/commits/c59c3930135bc32d4247d577becc05075b140def
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/segyio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
index 99cc2a9f9048..8f73ebd5e5ae 100644
--- a/pkgs/development/python-modules/segyio/default.nix
+++ b/pkgs/development/python-modules/segyio/default.nix
@@ -7,7 +7,6 @@
 , scikit-build
 , pytest
 , numpy
-, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
