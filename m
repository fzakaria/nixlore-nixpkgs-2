From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnunet, gnupg, gnupg_25_experimental: drop unused adns dependency
Date: Sun, 13 Dec 2026 02:47:15 +0000
Message-ID: <601645.patch.1c47f0c05212@nixpkgs.nixlore.dev>
In-Reply-To: <601645@nixpkgs.nixlore.dev>
References: <601645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601645/commits/1c47f0c052128ca23b8df747de6fd0cc3500ff29
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/gn/gnunet/package.nix                | 2 --
 pkgs/by-name/gn/gnupg/package.nix                 | 2 --
 pkgs/by-name/gn/gnupg_25_experimental/package.nix | 2 --
 3 files changed, 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
index 68efcc0bfeb5..bab632043213 100644
--- a/pkgs/by-name/gn/gnunet/package.nix
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -11,7 +11,6 @@
   pkg-config,
 
   # runtime deps
-  adns,
   bashNonInteractive,
   curl,
   gettext,
@@ -57,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    adns
     bashNonInteractive
     curl
     gmp
diff --git a/pkgs/by-name/gn/gnupg/package.nix b/pkgs/by-name/gn/gnupg/package.nix
index 16052b747fc1..a1a1abc65ce9 100644
--- a/pkgs/by-name/gn/gnupg/package.nix
+++ b/pkgs/by-name/gn/gnupg/package.nix
@@ -14,7 +14,6 @@
   libiconv,
   libksba,
   npth,
-  adns,
   bzip2,
   gnutls,
   libusb1,
@@ -71,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     npth
   ]
   ++ lib.optionals (!enableMinimal) [
-    adns
     bzip2
     gnutls
     libusb1
diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
index 5a6749ad76c2..27f91a85c49f 100644
--- a/pkgs/by-name/gn/gnupg_25_experimental/package.nix
+++ b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
@@ -13,7 +13,6 @@
   libiconv,
   libksba,
   npth,
-  adns,
   bzip2,
   gnutls,
   libusb1,
@@ -73,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     npth
   ]
   ++ lib.optionals (!enableMinimal) [
-    adns
     bzip2
     gnutls
     libusb1
