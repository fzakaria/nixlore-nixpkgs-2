From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] buildFHSUserEnvChrootenv: rename to buildFHSUserEnvChroot
Date: Sat, 01 Aug 2020 12:22:01 +0000
Message-ID: <94442.patch.dca51dc3fd6c@nixpkgs.nixlore.dev>
In-Reply-To: <94442@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442/commits/dca51dc3fd6c6e49558296375093b62bf7b956e1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e23dee44690..101679891a91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -154,8 +154,8 @@ in
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
   # TODO: eventually migrate everything to buildFHSUserEnvBubblewrap
-  buildFHSUserEnv = buildFHSUserEnvChrootenv;
-  buildFHSUserEnvChrootenv = callPackage ../build-support/build-fhs-userenv { };
+  buildFHSUserEnv = buildFHSUserEnvChroot;
+  buildFHSUserEnvChroot = callPackage ../build-support/build-fhs-userenv { };
   buildFHSUserEnvBubblewrap = callPackage ../build-support/build-fhs-userenv-bubblewrap { };
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
