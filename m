From: =?utf-8?q?Vic_Sh=C3=B3stak?= <vic@shostak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update 1.17.nix
Date: Fri, 11 Feb 2022 17:32:16 +0000
Message-ID: <159296.patch.7a2d92ad2dfa@nixpkgs.nixlore.dev>
In-Reply-To: <159296@nixpkgs.nixlore.dev>
References: <159296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159296/commits/7a2d92ad2dfa8d627a2ef67518d36d2215055d4c
X-GitHub-Login: koddr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Go to 1.17.7
---
 pkgs/development/compilers/go/1.17.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
index 42ac6edbe6ca..2f0b16229340 100644
--- a/pkgs/development/compilers/go/1.17.nix
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -50,7 +50,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.17.5";
+  version = "1.17.7";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
