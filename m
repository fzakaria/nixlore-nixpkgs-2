From: "kraem" <ebrin.ronnie@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] linux: 4.4.250 -> 4.4.251
Date: Wed, 13 Jan 2021 12:25:50 +0000
Message-ID: <109274.patch.d8446aa7998e@nixpkgs.nixlore.dev>
In-Reply-To: <109274@nixpkgs.nixlore.dev>
References: <109274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109274/commits/d8446aa7998edc4f8be7df05c60a98d04e69e176
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38d7d69afae21347d638840964e08196f3179a22)
---
 pkgs/os-specific/linux/kernel/linux-4.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-4.4.nix b/pkgs/os-specific/linux/kernel/linux-4.4.nix
index 6ff11414fced..ae832fe58aaf 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.4.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.4.nix
@@ -1,11 +1,11 @@
 { stdenv, buildPackages, fetchurl, perl, buildLinux, ... } @ args:
 
 buildLinux (args // rec {
-  version = "4.4.250";
+  version = "4.4.251";
   extraMeta.branch = "4.4";
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
-    sha256 = "12m14j8654rawj2znkyhvcnwnf53x10zlghxd0mpl8dfzwvn2f5b";
+    sha256 = "13mnlwwcwvbyqn8lafjymq66qjfj7nksdiyrcgymx8s03z1why86";
   };
 } // (args.argsOverride or {}))
