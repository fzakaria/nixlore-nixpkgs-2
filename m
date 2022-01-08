From: "Sebastian Pipping" <sebastian@pipping.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uriparser: 0.9.5 -> 0.9.5 (security, fixes #153777)
Date: Sat, 08 Jan 2022 20:23:44 +0000
Message-ID: <154043.patch.ee4f0eeaf2a7@nixpkgs.nixlore.dev>
In-Reply-To: <154043@nixpkgs.nixlore.dev>
References: <154043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154043/commits/ee4f0eeaf2a78ba5bc3d21861b657b65810d6e0b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86b4d69a1488057fee23e9809822c31eb91ad78b)
---
 pkgs/development/libraries/uriparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/uriparser/default.nix b/pkgs/development/libraries/uriparser/default.nix
index db36e31ae874..0c48c6500c53 100644
--- a/pkgs/development/libraries/uriparser/default.nix
+++ b/pkgs/development/libraries/uriparser/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "uriparser";
-  version = "0.9.5";
+  version = "0.9.6";
 
   # Release tarball differs from source tarball
   src = fetchurl {
     url = "https://github.com/uriparser/uriparser/releases/download/${pname}-${version}/${pname}-${version}.tar.bz2";
-    sha256 = "0v30qr5hl3xybl9nzwaw46kblwn94w5xpri22wanrrpjlzmn306x";
+    sha256 = "9ce4c3f151e78579f23937b44abecb428126863ad02e594e115e882353de905b";
   };
 
   nativeBuildInputs = [ cmake ];
