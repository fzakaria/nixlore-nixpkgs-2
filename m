From: "M. Ian Graham" <games@miangraham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dico: enable dicod wordnet module
Date: Sun, 09 Oct 2022 22:54:19 +0000
Message-ID: <195296.patch.8054a2933de8@nixpkgs.nixlore.dev>
In-Reply-To: <195296@nixpkgs.nixlore.dev>
References: <195296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195296/commits/8054a2933de896a40d9a466005fa718a65d96e68
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dico/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dico/default.nix b/pkgs/servers/dico/default.nix
index 0275046aa252..ecb5f0d95711 100644
--- a/pkgs/servers/dico/default.nix
+++ b/pkgs/servers/dico/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, lib, stdenv, libtool, gettext, zlib, readline, gsasl
-, guile, python3, pcre, libffi, groff }:
+, guile, python3, pcre, libffi, groff, wordnet }:
 
 stdenv.mkDerivation rec {
   pname = "dico";
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ groff ];
 
   buildInputs =
-    [ libtool gettext zlib readline gsasl guile python3 pcre libffi ];
+    [ libtool gettext zlib readline gsasl guile python3 pcre libffi wordnet ];
 
   strictDeps = true;
 
