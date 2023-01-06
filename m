From: "Nathan Jaremko" <nathan.jaremko@getcensus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Default to no patches
Date: Fri, 06 Jan 2023 18:25:57 +0000
Message-ID: <209353.patch.6ff21437aac1@nixpkgs.nixlore.dev>
In-Reply-To: <209353@nixpkgs.nixlore.dev>
References: <209353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209353/commits/6ff21437aac1249b24498bc671e025542a444d82
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 1f9980a554b1..e64455874777 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -24,7 +24,7 @@ let
     self = lib.makeOverridable (
       { stdenv, buildPackages, lib
       , fetchurl, fetchpatch, fetchFromSavannah, fetchFromGitHub
-      , useRailsExpress ? true
+      , useRailsExpress ? false
       , rubygemsSupport ? true
       , zlib, zlibSupport ? true
       , openssl, openssl_1_1, opensslSupport ? true
