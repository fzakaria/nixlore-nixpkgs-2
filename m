From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gap: remove m4 dependency
Date: Thu, 28 May 2020 14:12:59 +0000
Message-ID: <89111.patch.e2e45e163c3d@nixpkgs.nixlore.dev>
In-Reply-To: <89111@nixpkgs.nixlore.dev>
References: <89111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89111/commits/e2e45e163c3d00ad977a2491da813e72b70f7b20
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary, since the build system was significantly overhauled
/ replaced by Max Horn.
---
 pkgs/applications/science/math/gap/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
index 52554e9af369..280288754f2b 100644
--- a/pkgs/applications/science/math/gap/default.nix
+++ b/pkgs/applications/science/math/gap/default.nix
@@ -3,7 +3,6 @@
 , fetchurl
 , fetchpatch
 , makeWrapper
-, m4
 , gmp
 # one of
 # - "minimal" (~400M):
@@ -76,7 +75,6 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--with-gmp=system" ];
 
   buildInputs = [
-    m4
     gmp
   ];
 
