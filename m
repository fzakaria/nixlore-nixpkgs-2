From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_sile:_0.10.8_=E2=86=92_0.10.9?=
Date: Fri, 03 Jul 2020 09:35:10 +0000
Message-ID: <92152.patch.ae9f5534bccd@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152/commits/ae9f5534bccd19ff9e32a5760ea2cb01437271da
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/sile/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index 67b489746092..28a5adc762d9 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -3,8 +3,6 @@
 , fetchurl
 , makeWrapper
 , pkgconfig
-, autoconf
-, automake
 , harfbuzz
 , icu
 , poppler_utils
@@ -37,7 +35,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sile";
-  version = "0.10.8";
+  version = "0.10.9";
 
   src = fetchurl {
     url = "https://github.com/sile-typesetter/sile/releases/download/v${version}/${pname}-${version}.tar.xz";
