From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtree: remove unnecessary fetchpatch input
Date: Fri, 13 May 2022 00:13:07 +0000
Message-ID: <172783.patch.b38eb9ec0363@nixpkgs.nixlore.dev>
In-Reply-To: <172783@nixpkgs.nixlore.dev>
References: <172783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172783/commits/b38eb9ec0363621095b46574cbaa48c6d9c36a12
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested here https://github.com/NixOS/nixpkgs/pull/172446#discussion_r871249683
---
 pkgs/development/tools/misc/libtree/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
index 141ccc24c36e..219ce239f488 100644
--- a/pkgs/development/tools/misc/libtree/default.nix
+++ b/pkgs/development/tools/misc/libtree/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , binutils
 , chrpath
 , cmake
