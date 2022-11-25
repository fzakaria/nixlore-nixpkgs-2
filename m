From: "prtzl" <matej.blagsic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded: 10.3 -> 11.3.rel1
Date: Fri, 25 Nov 2022 07:39:12 +0000
Message-ID: <202791.patch.35852be31309@nixpkgs.nixlore.dev>
In-Reply-To: <202791@nixpkgs.nixlore.dev>
References: <202791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202791/commits/35852be313097a22016def6346df8de1cfd97d86
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adb2e740cfbc5d0f91e21d5ebf91441c70ccbf96)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8aeb372c76f..eafc833ae81d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14225,7 +14225,7 @@ with pkgs;
   gcc-arm-embedded-9 = callPackage ../development/compilers/gcc-arm-embedded/9 {};
   gcc-arm-embedded-10 = callPackage ../development/compilers/gcc-arm-embedded/10 {};
   gcc-arm-embedded-11 = callPackage ../development/compilers/gcc-arm-embedded/11 {};
-  gcc-arm-embedded = gcc-arm-embedded-10;
+  gcc-arm-embedded = gcc-arm-embedded-11;
 
   # Has to match the default gcc so that there are no linking errors when
   # using C/C++ libraries in D packages
