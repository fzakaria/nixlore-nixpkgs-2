From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] rocm-runtime: 3.7.0 -> 3.8.0
Date: Fri, 18 Sep 2020 18:46:18 +0000
Message-ID: <98230.patch.c1c5e46e2f0f@nixpkgs.nixlore.dev>
In-Reply-To: <98230@nixpkgs.nixlore.dev>
References: <98230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98230/commits/c1c5e46e2f0f86d72b6ecc9ae88102f3ec91098e
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tag refers to the same commit as 3.7.0, so the hash did not
change.
---
 pkgs/development/libraries/rocm-runtime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rocm-runtime/default.nix b/pkgs/development/libraries/rocm-runtime/default.nix
index 6f573adabe13..57635a3470cb 100644
--- a/pkgs/development/libraries/rocm-runtime/default.nix
+++ b/pkgs/development/libraries/rocm-runtime/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "rocm-runtime";
-  version = "3.7.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "RadeonOpenCompute";
