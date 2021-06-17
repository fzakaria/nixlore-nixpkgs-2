From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vala_0_44: drop
Date: Thu, 17 Jun 2021 17:14:30 +0000
Message-ID: <127243.patch.c352a08ade5e@nixpkgs.nixlore.dev>
In-Reply-To: <127243@nixpkgs.nixlore.dev>
References: <127243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127243/commits/c352a08ade5ec477dad5adc1bef388bf3dfa2a96
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 5 -----
 pkgs/top-level/all-packages.nix             | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 1e4c2b88d5f7..9de2f9f73f4b 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -111,11 +111,6 @@ in rec {
     sha256 = "1pxpack8rrmywlf47v440hc6rv3vi8q9c6niwqnwikxvb2pwf3w7";
   };
 
-  vala_0_44 = generic {
-    version = "0.44.11";
-    sha256 = "06spdvm9q9k4riq1d2fxkyc8d88bcv460v360465iy1lnj3z9x2s";
-  };
-
   vala_0_46 = generic {
     version = "0.46.13";
     sha256 = "0d7l4vh2xra3q75kw3sy2d9bn5p6s3g3r7j37bdn6ir8l3wp2ivs";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a0100edb7bc..d195b9fa0b19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12077,7 +12077,6 @@ in
 
   inherit (callPackage ../development/compilers/vala { })
     vala_0_40
-    vala_0_44
     vala_0_46
     vala_0_48
     vala_0_50
