From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perl-cross: 1.3.5 -> fdb64a1
Date: Thu, 18 Mar 2021 11:16:52 +0000
Message-ID: <116737.patch.aaadb0b26402@nixpkgs.nixlore.dev>
In-Reply-To: <116737@nixpkgs.nixlore.dev>
References: <116737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116737/commits/aaadb0b264024e7a8cafe8182ea47d889d11ec4f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 66e0b284fc0d..6496bc978864 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -168,11 +168,11 @@ let
       priority = 6; # in `buildEnv' (including the one inside `perl.withPackages') the library files will have priority over files in `perl`
     };
   } // optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) rec {
-    crossVersion = "1.3.5"; # Jan 24, 2021
+    crossVersion = "fdb64a18b878c766393bb18c1a0949397ad351ff"; # Feb 20, 2021
 
     perl-cross-src = fetchurl {
       url = "https://github.com/arsv/perl-cross/archive/${crossVersion}.tar.gz";
-      sha256 = "1sa2f8s1hc604g5y98w6m6y5q43s9jiyrpnp4b34zkfx1qs3w6l4";
+      sha256 = "1lpd7clyav2cm7rlxhnr54kal297p97b0z985lcrj4gfhfi3v7ll";
     };
 
     depsBuildBuild = [ buildPackages.stdenv.cc makeWrapper ];
