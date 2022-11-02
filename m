From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_19: 1.19.2 -> 1.19.3
Date: Wed, 02 Nov 2022 10:58:52 +0000
Message-ID: <199144.patch.13045bf1ec0e@nixpkgs.nixlore.dev>
In-Reply-To: <199144@nixpkgs.nixlore.dev>
References: <199144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199144/commits/13045bf1ec0ef32df17f158086a5c0a91a57f256
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://go.dev/doc/devel/release#go1.19.3
https://groups.google.com/g/golang-announce/c/mbHY1UY3BaM
---
 pkgs/development/compilers/go/1.19.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index 0017bd8c482c..0d977ec3af3a 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -45,11 +45,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.19.2";
+  version = "1.19.3";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${version}.src.tar.gz";
-    sha256 = "sha256-LOkw1wqTHeZg/a8nHXAZJ5OxskAnJkW/AnV3n2cE32s=";
+    sha256 = "sha256-GKwmPjkhC89o2F9DcOl/sXNBZplaH2P7OLT24H2Q0hI=";
   };
 
   strictDeps = true;
