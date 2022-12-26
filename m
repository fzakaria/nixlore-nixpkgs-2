From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getdns: 1.7.2 -> 1.7.3
Date: Mon, 26 Dec 2022 00:43:24 +0000
Message-ID: <207767.patch.6bdc91e5676e@nixpkgs.nixlore.dev>
In-Reply-To: <207767@nixpkgs.nixlore.dev>
References: <207767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207767/commits/6bdc91e5676e1d331544065e276783074f63c5cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/getdns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
index 00a15e831ae7..31a405a7fe26 100644
--- a/pkgs/development/libraries/getdns/default.nix
+++ b/pkgs/development/libraries/getdns/default.nix
@@ -12,7 +12,7 @@ in rec {
 
   getdns = stdenv.mkDerivation rec {
     pname = "getdns";
-    version = "1.7.2";
+    version = "1.7.3";
     outputs = [ "out" "dev" "lib" "man" ];
 
     src = fetchurl {
@@ -22,7 +22,7 @@ in rec {
         }/${pname}-${version}.tar.gz";
       sha256 =
         # upstream publishes hashes in hex format
-        "db89fd2a940000e03ecf48d0232b4532e5f0602e80b592be406fd57ad76fdd17";
+        "sha256-8UBMolDwLjehGKoAzw7Cy+EYluBgxtNpxnYbrqfVWiw=";
     };
 
     nativeBuildInputs = [ cmake doxygen ];
