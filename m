From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/servers/nosql/aerospike/default.nix
Date: Sat, 02 Oct 2021 18:22:54 +0000
Message-ID: <140306.patch.4131a89c8bf7@nixpkgs.nixlore.dev>
In-Reply-To: <140306@nixpkgs.nixlore.dev>
References: <140306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140306/commits/4131a89c8bf72050aa630c2f9cea43ce78d0f036
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/nosql/aerospike/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/aerospike/default.nix b/pkgs/servers/nosql/aerospike/default.nix
index eafb96d4551e..4547ce448eb6 100644
--- a/pkgs/servers/nosql/aerospike/default.nix
+++ b/pkgs/servers/nosql/aerospike/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     substituteInPlace build/gen_version --replace 'git describe' 'echo ${version}'
 
     # drop blanket -Werror
-    substituteInPlace make_in/Makefile.in --replace '-Werror' ' '
+    substituteInPlace make_in/Makefile.in --replace '-Werror' ''
   '';
 
   installPhase = ''
