From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc49: mark unsupported on aarch64-darwin
Date: Sat, 20 Aug 2022 22:13:03 +0000
Message-ID: <187646.patch.1b0a51cbb72d@nixpkgs.nixlore.dev>
In-Reply-To: <187646@nixpkgs.nixlore.dev>
References: <187646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187646/commits/1b0a51cbb72d6c5801407279ddd73c5f5541469f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not supported and likely too old to be supported.
---
 pkgs/development/compilers/gcc/4.9/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
index cc675de22549..b93291c19d82 100644
--- a/pkgs/development/compilers/gcc/4.9/default.nix
+++ b/pkgs/development/compilers/gcc/4.9/default.nix
@@ -329,6 +329,7 @@ stdenv.mkDerivation ({
     maintainers = with lib.maintainers; [ veprbl ];
 
     platforms = lib.platforms.unix;
+    badPlatforms = [ "aarch64-darwin" ];
   };
 }
 
