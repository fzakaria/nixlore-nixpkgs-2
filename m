From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] mid2key: trivial fixup after commit e0476d93fe71d
Date: Wed, 31 Aug 2022 08:36:45 +0000
Message-ID: <189089.patch.3be38cc7338a@nixpkgs.nixlore.dev>
In-Reply-To: <189089@nixpkgs.nixlore.dev>
References: <189089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189089/commits/3be38cc7338a9ea0d3f68cd49dd9c5a5bf491c17
X-GitHub-Login: atanhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like noone cares, but getting it back seems easy.

(cherry picked from commit 2ae3c22cd0dbcf269125d75a87d9a24261ff7f96)
---
 pkgs/applications/audio/mid2key/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/mid2key/default.nix b/pkgs/applications/audio/mid2key/default.nix
index 0a5aecfecb0f..d4af7108c159 100644
--- a/pkgs/applications/audio/mid2key/default.nix
+++ b/pkgs/applications/audio/mid2key/default.nix
@@ -7,12 +7,10 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dnschneid";
     repo = "mid2key";
-    rev = "v${version}";
-    sha256 = "0j2vsjvdgx51nd1qmaa18mcy0yw9pwrhbv2mdwnf913bwsk4y904";
+    rev = "r${version}";
+    sha256 = "Zo0mqdBJ1JKD9ZCA8te3f5opyYslFncYcx9iuXq2B9g=";
   };
 
-  unpackPhase = "tar xvzf $src";
-
   buildInputs = [ alsa-lib libX11 libXi libXtst xorgproto ];
 
   buildPhase = "make";
