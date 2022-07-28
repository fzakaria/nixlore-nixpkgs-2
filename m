From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mktorrent: formatting
Date: Thu, 28 Jul 2022 02:16:03 +0000
Message-ID: <183179.patch.00ed43c4ede1@nixpkgs.nixlore.dev>
In-Reply-To: <183179@nixpkgs.nixlore.dev>
References: <183179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183179/commits/00ed43c4ede1e0fa5b04f64b13b35b3b2bed552d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f99d1b6b6b1fb9556ef2b0db52fa5a22b5e651d)
---
 pkgs/tools/misc/mktorrent/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/mktorrent/default.nix b/pkgs/tools/misc/mktorrent/default.nix
index 089caac7884a..2f168bacbc95 100644
--- a/pkgs/tools/misc/mktorrent/default.nix
+++ b/pkgs/tools/misc/mktorrent/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchFromGitHub, openssl}:
+{ lib, stdenv, fetchFromGitHub, openssl }:
 
 stdenv.mkDerivation rec {
   pname = "mktorrent";
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl ];
 
-  meta = {
-    homepage = "https://github.com/pobrn/mktorrent/wiki";
-    license = lib.licenses.gpl2Plus;
+  meta = with lib; {
     description = "Command line utility to create BitTorrent metainfo files";
-    maintainers = with lib.maintainers; [Profpatsch];
+    homepage = "https://github.com/pobrn/mktorrent/wiki";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ Profpatsch ];
   };
 }
