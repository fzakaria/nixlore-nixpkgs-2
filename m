From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/kyotocabinet/default.nix
Date: Mon, 14 Jun 2021 13:45:25 +0000
Message-ID: <126836.patch.5f66b8dc492a@nixpkgs.nixlore.dev>
In-Reply-To: <126836@nixpkgs.nixlore.dev>
References: <126836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126836/commits/5f66b8dc492a8638f84054f5ee8cc92af357c86b
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/kyotocabinet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kyotocabinet/default.nix b/pkgs/development/libraries/kyotocabinet/default.nix
index 0f1bf1920e5c..9e550bd891d3 100644
--- a/pkgs/development/libraries/kyotocabinet/default.nix
+++ b/pkgs/development/libraries/kyotocabinet/default.nix
@@ -1,7 +1,8 @@
 { lib, stdenv, fetchurl, zlib }:
 
 stdenv.mkDerivation rec {
-  name = "kyotocabinet-1.2.79";
+  pname = "kyotocabinet";
+  version = "1.2.79";
 
   src = fetchurl {
     url = "https://dbmx.net/kyotocabinet/pkg/${name}.tar.gz";
