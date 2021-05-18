From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fltk: 1.3.5 -> 1.3.6
Date: Tue, 18 May 2021 12:39:19 +0000
Message-ID: <123512.patch.bdc9d81c687f@nixpkgs.nixlore.dev>
In-Reply-To: <123512@nixpkgs.nixlore.dev>
References: <123512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123512/commits/bdc9d81c687f8c38e6fb0497be54fdc090bd406c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fltk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 5cbd993fc646..c0d263fd5207 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -4,7 +4,7 @@
 }:
 
 let
-  version = "1.3.5";
+  version = "1.3.6";
 in
 
 stdenv.mkDerivation {
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.fltk.org/pub/fltk/${version}/fltk-${version}-source.tar.gz";
-    sha256 = "00jp24z1818k9n6nn6lx7qflqf2k13g4kxr0p8v1d37kanhb4ac7";
+    sha256 = "sha256-mqx1756be9e1M4pMDU3VNubCLqexXqYiqh2PH6MNN6s=";
   };
 
   patches = lib.optionals stdenv.isDarwin [ ./nsosv.patch ];
