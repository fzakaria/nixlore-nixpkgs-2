From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monetdb: 11.55.9 -> 11.55.11
Date: Sun, 13 Dec 2026 20:34:44 +0000
Message-ID: <602009.patch.244e778779ac@nixpkgs.nixlore.dev>
In-Reply-To: <602009@nixpkgs.nixlore.dev>
References: <602009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602009/commits/244e778779acf91a63c54c3c57e671643aeb35da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monetdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monetdb/package.nix b/pkgs/by-name/mo/monetdb/package.nix
index 1eb4b00e1121..39b0b09cb6e7 100644
--- a/pkgs/by-name/mo/monetdb/package.nix
+++ b/pkgs/by-name/mo/monetdb/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monetdb";
-  version = "11.55.9";
+  version = "11.55.11";
 
   src = fetchurl {
     url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-lfWu7p88twrEYsp8XudOfAGjWn3eacFQH13bgLnYpGg=";
+    hash = "sha256-3npsuQEPuikpEFkrc+QNsHSNWBSMuVShEiimoaQWiH4=";
   };
 
   nativeBuildInputs = [
