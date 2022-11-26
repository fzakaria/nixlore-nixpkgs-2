From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spring: use python3
Date: Sat, 26 Nov 2022 04:17:23 +0000
Message-ID: <202973.patch.a8e135fbb2df@nixpkgs.nixlore.dev>
In-Reply-To: <202973@nixpkgs.nixlore.dev>
References: <202973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202973/commits/a8e135fbb2df671d6cb2699ef159864cd425f6af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/spring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
index 12c3ce59e675..4fa3cd76ae4c 100644
--- a/pkgs/games/spring/default.nix
+++ b/pkgs/games/spring/default.nix
@@ -21,7 +21,7 @@
 , curl
 , makeWrapper
 , jdk
-, python
+, python3
 , systemd
 , libunwind
 , which
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     minizip
   ]
   ++ lib.optional withAI jdk
-  ++ lib.optional withAI python;
+  ++ lib.optional withAI python3;
 
   NIX_CFLAGS_COMPILE = "-fpermissive"; # GL header minor incompatibility
 
