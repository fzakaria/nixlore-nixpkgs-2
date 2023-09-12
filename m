From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] Remove nonsense
Date: Tue, 12 Sep 2023 18:29:33 +0000
Message-ID: <254801.patch.8aa49ebdc615@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/8aa49ebdc6157ac80c4c21c8eac61e39e37762b1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/compat.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/compat.nix b/pkgs/os-specific/bsd/freebsd/compat.nix
index 2219991449c8..6e21c9f923be 100644
--- a/pkgs/os-specific/bsd/freebsd/compat.nix
+++ b/pkgs/os-specific/bsd/freebsd/compat.nix
@@ -132,13 +132,9 @@ mkDerivation {
     "HOST_INCLUDE_ROOT=${lib.getDev stdenv.cc.libc}/include"
   ];
 
-  # TODO rhelmot clean up
   installPhase = ''
     mkdir -p $out/{0,1}-include $out/lib $out/share/man $out/bin $out/include
     cp --no-preserve=mode -r cross-build/include/common/* $out/0-include
-    echo awawawawawawawawa
-    pwd
-    ls
     cp libegacy.a $out/lib
     cp *.3.gz $out/share/man
     for grp in $(make $makeFlags -V INCSGROUPS); do
