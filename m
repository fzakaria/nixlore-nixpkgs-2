From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmpack: build with config=release
Date: Sun, 25 Sep 2022 12:19:51 +0000
Message-ID: <192884.patch.57b303909207@nixpkgs.nixlore.dev>
In-Reply-To: <192884@nixpkgs.nixlore.dev>
References: <192884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192884/commits/57b303909207336077a3173f45e7203e803b2a42
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmpack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libmpack/default.nix b/pkgs/development/libraries/libmpack/default.nix
index b62da40499cd..3ec800f890fe 100644
--- a/pkgs/development/libraries/libmpack/default.nix
+++ b/pkgs/development/libraries/libmpack/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ libtool ];
 
-  makeFlags = [ "LIBTOOL=libtool" "PREFIX=$(out)" ];
+  makeFlags = [ "LIBTOOL=libtool" "PREFIX=$(out)" "config=release" ];
 
   meta = with lib; {
     description = "Simple implementation of msgpack in C";
