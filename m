From: "Joshua Fern" <JoshuaFern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] remove superfluous lines
Date: Fri, 31 Dec 2021 13:45:23 +0000
Message-ID: <152936.patch.69c38c88b544@nixpkgs.nixlore.dev>
In-Reply-To: <152936@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936/commits/69c38c88b54420a08734553372cc2026976c9c8a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/emulators/citra/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index 66e3bde95796..302af6e5a5d3 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -1,6 +1,5 @@
 { branch ? "nightly", libsForQt5, fetchFromGitHub }:
-let inherit libsForQt5 fetchFromGitHub;
-in {
+{
   nightly = libsForQt5.callPackage ./base.nix rec {
     pname = "citra-${branch}";
     version = "1742";
