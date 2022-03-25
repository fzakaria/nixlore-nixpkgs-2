From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tintin: 2.02.12 -> 2.02.20
Date: Fri, 25 Mar 2022 23:34:00 +0000
Message-ID: <165797.patch.5b2d665b04bf@nixpkgs.nixlore.dev>
In-Reply-To: <165797@nixpkgs.nixlore.dev>
References: <165797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165797/commits/5b2d665b04bf8aa598dd09e1d573ac41e5057432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tintin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/tintin/default.nix b/pkgs/games/tintin/default.nix
index 2388158a36ac..8e42e3ac52ff 100644
--- a/pkgs/games/tintin/default.nix
+++ b/pkgs/games/tintin/default.nix
@@ -8,11 +8,11 @@ assert tlsSupport -> gnutls != null;
 
 stdenv.mkDerivation rec {
   pname = "tintin";
-  version = "2.02.12";
+  version = "2.02.20";
 
   src = fetchurl {
     url    = "mirror://sourceforge/tintin/tintin-${version}.tar.gz";
-    sha256 = "sha256-tvn9TywefNyM/0Fy16gAFJYbA5Q4DO2RgiCdw014GgA=";
+    sha256 = "sha256-MxZz5u48lFzyfhwNcc7BIlydmSWI7XOypwfExJUj6NI=";
   };
 
   nativeBuildInputs = lib.optional tlsSupport gnutls.dev;
