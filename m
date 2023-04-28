From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php80Extensions.swoole: 5.0.1 -> 5.0.3
Date: Fri, 28 Apr 2023 19:19:26 +0000
Message-ID: <228776.patch.741eb276a87d@nixpkgs.nixlore.dev>
In-Reply-To: <228776@nixpkgs.nixlore.dev>
References: <228776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228776/commits/741eb276a87d3d5681e2a3cba22443a82043dbba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/swoole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index bd62e06233a8..fa739f16a97d 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, buildPecl, php, valgrind, pcre2, fetchFromGitHub }:
 
 let
-  version = "5.0.1";
+  version = "5.0.3";
 in buildPecl {
   inherit version;
   pname = "swoole";
@@ -10,7 +10,7 @@ in buildPecl {
     owner = "swoole";
     repo = "swoole-src";
     rev = "v${version}";
-    sha256 = "sha256-d0xccbfOmebWR14oTUviWz/mB5IA7iXn0uUWxTQRd9w=";
+    sha256 = "sha256-xadseYMbA+llzTf9JFIitJK2iR0dN8vAjv3n9/e7FGs=";
   };
 
   buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.isDarwin) [ valgrind ];
