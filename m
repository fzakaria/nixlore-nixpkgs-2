From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librem: 1.0.0 -> 2.0.0
Date: Sun, 13 Mar 2022 13:15:47 +0000
Message-ID: <163998.patch.9f7eb367b6fa@nixpkgs.nixlore.dev>
In-Reply-To: <163998@nixpkgs.nixlore.dev>
References: <163998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163998/commits/9f7eb367b6fa15cedca36b2cfc436d2b4ccd94d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librem/default.nix b/pkgs/development/libraries/librem/default.nix
index 23c1f2cc3457..3d7147e158ec 100644
--- a/pkgs/development/libraries/librem/default.nix
+++ b/pkgs/development/libraries/librem/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenv, fetchFromGitHub, zlib, openssl, libre }:
 stdenv.mkDerivation rec {
-  version = "1.0.0";
+  version = "2.0.0";
   pname = "librem";
   src = fetchFromGitHub {
     owner = "baresip";
     repo = "rem";
     rev = "v${version}";
-    sha256 = "sha256-6Xe9zT0qLLGe1+QCQ9NALoDTaRhHpaTLbCbA+kV7hOA=";
+    sha256 = "sha256-w3aWvrCbqfm30F+U2kBSd+bJYd9KWCzo6QLJvskjy8Y=";
   };
   buildInputs = [ zlib openssl libre ];
   makeFlags = [
