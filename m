From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/53] maintainers: remove markWot
Date: Thu, 23 Jun 2022 00:44:09 +0000
Message-ID: <178656.patch.a2e2f9128d11@nixpkgs.nixlore.dev>
In-Reply-To: <178656@nixpkgs.nixlore.dev>
References: <178656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178656/commits/a2e2f9128d11246e690aee4a2e2b2045ac1d1204
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no github account linked
---
 maintainers/maintainer-list.nix         | 4 ----
 pkgs/tools/networking/cntlm/default.nix | 1 -
 pkgs/tools/security/radamsa/default.nix | 2 +-
 3 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5996c05b0b0c..ec017f963ad6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7844,10 +7844,6 @@
     githubId = 26470037;
     name = "Markus Kowalewski";
   };
-  markWot = {
-    email = "markus@wotringer.de";
-    name = "Markus Wotringer";
-  };
   marijanp = {
     name = "Marijan Petričević";
     email = "marijan.petricevic94@gmail.com";
diff --git a/pkgs/tools/networking/cntlm/default.nix b/pkgs/tools/networking/cntlm/default.nix
index fdfac8fdcbc2..a3b0b9ac5544 100644
--- a/pkgs/tools/networking/cntlm/default.nix
+++ b/pkgs/tools/networking/cntlm/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
     maintainers =
       [
         maintainers.qknight
-        maintainers.markWot
         maintainers.carlosdagos
       ];
     platforms = platforms.linux ++ platforms.darwin;
diff --git a/pkgs/tools/security/radamsa/default.nix b/pkgs/tools/security/radamsa/default.nix
index 2ddbc4034926..c8b084e1e312 100644
--- a/pkgs/tools/security/radamsa/default.nix
+++ b/pkgs/tools/security/radamsa/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     description = "A general purpose fuzzer";
     longDescription = "Radamsa is a general purpose data fuzzer. It reads data from given sample files, or standard input if none are given, and outputs modified data. It is usually used to generate malformed data for testing programs.";
     homepage =  "https://gitlab.com/akihe/radamsa";
-    maintainers = [ lib.maintainers.markWot ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
