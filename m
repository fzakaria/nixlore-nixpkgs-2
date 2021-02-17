From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] inform6: 6.34-6.12.2 -> 6.34-6.12.4-1
Date: Wed, 17 Feb 2021 03:32:21 +0000
Message-ID: <113360.patch.c15a12a01405@nixpkgs.nixlore.dev>
In-Reply-To: <113360@nixpkgs.nixlore.dev>
References: <113360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113360/commits/c15a12a014056bc0f11b6a3284db6c8a95b3079a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/inform6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/inform6/default.nix b/pkgs/development/compilers/inform6/default.nix
index f0c182f02077..57a7ef3c1b91 100644
--- a/pkgs/development/compilers/inform6/default.nix
+++ b/pkgs/development/compilers/inform6/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "inform6";
-  version = "6.34-6.12.2";
+  version = "6.34-6.12.4-1";
 
   src = fetchurl  {
     url = "https://ifarchive.org/if-archive/infocom/compilers/inform6/source/inform-${version}.tar.gz";
-    sha256 = "c149f143f2c29a4cb071e578afef8097647cc9e823f7fcfab518ac321d9d259f";
+    sha256 = "sha256-jMGYPHu+1/I/zzzVSf6NwQsaUGuVEpw16fYdLnm4UpU=";
   };
 
   buildInputs = [ perl ];
