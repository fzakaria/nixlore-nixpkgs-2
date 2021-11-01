From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spago: 0.20.2 -> 0.20.3
Date: Mon, 01 Nov 2021 02:48:55 +0000
Message-ID: <144069.patch.b6aa7a0eb68d@nixpkgs.nixlore.dev>
In-Reply-To: <144069@nixpkgs.nixlore.dev>
References: <144069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144069/commits/b6aa7a0eb68d1363449ff8f59aaaef6c4108a018
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/purescript/spago/spago.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/purescript/spago/spago.nix b/pkgs/development/tools/purescript/spago/spago.nix
index 0bd33f19f8e9..e5ae66f741c4 100644
--- a/pkgs/development/tools/purescript/spago/spago.nix
+++ b/pkgs/development/tools/purescript/spago/spago.nix
@@ -14,11 +14,11 @@
 }:
 mkDerivation {
   pname = "spago";
-  version = "0.20.2";
+  version = "0.20.3";
   src = fetchgit {
     url = "https://github.com/purescript/spago.git";
-    sha256 = "11jh3bszvl8zfi4xcabpx43jply28dxdywd6fadxspaa05jdxxn2";
-    rev = "0f38c9153e46f30e9d87963e181f5c1a595f4b64";
+    sha256 = "0bsi2qgadmgn6jqvpnbpha99nlz8rgv8jb12mpqqwvk3w907kk7n";
+    rev = "96ea7fee244d8c64705024c3110ec55943bc8852";
     fetchSubmodules = true;
   };
   isLibrary = true;
