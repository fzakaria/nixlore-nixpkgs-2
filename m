From: "Luke Rewega" <lrewega@buf.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go_1_17: 1.17.8 -> 1.17.9
Date: Wed, 13 Apr 2022 01:34:04 +0000
Message-ID: <168432.patch.c0181ab5ecb6@nixpkgs.nixlore.dev>
In-Reply-To: <168432@nixpkgs.nixlore.dev>
References: <168432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168432/commits/c0181ab5ecb6a2e9fe53b44739935225dddc87f3
X-GitHub-Login: lrewega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.17.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
index 28d5ffdc6dff..2360b09d3e60 100644
--- a/pkgs/development/compilers/go/1.17.nix
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -55,11 +55,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.17.8";
+  version = "1.17.9";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
-    sha256 = "sha256-Lv/NiYFA2nmgYfN4TKT42LE9gR+yq+na0kBEQtq733o=";
+    sha256 = "sha256-djrUuvuAqSBEWMX6K45zJ/qXGu5FQlLA42LBEjYVaBM=";
   };
 
   # perl is used for testing go vet
