From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] graalvm*-ce: remove unneeded params
Date: Thu, 09 Feb 2023 22:21:47 +0000
Message-ID: <215583.patch.78c9e8b76e12@nixpkgs.nixlore.dev>
In-Reply-To: <215583@nixpkgs.nixlore.dev>
References: <215583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215583/commits/78c9e8b76e129fdfe3693dbaebca43b5445ed3c2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition/default.nix            | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index d933672f72d0..d328c8741297 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -2,9 +2,6 @@
 , stdenv
 , callPackage
 , fetchurl
-, gcc
-, glibc
-, zlib
 }:
 
 let
