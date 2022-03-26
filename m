From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mime-types: unrot url
Date: Sat, 26 Mar 2022 18:39:25 +0000
Message-ID: <165864.patch.ac1ac63f3b2f@nixpkgs.nixlore.dev>
In-Reply-To: <165864@nixpkgs.nixlore.dev>
References: <165864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165864/commits/ac1ac63f3b2f70be7f972db3b59aa8d739016b04
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/mime-types/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/misc/mime-types/default.nix b/pkgs/data/misc/mime-types/default.nix
index 77b67e48f923..f019339d2b0c 100644
--- a/pkgs/data/misc/mime-types/default.nix
+++ b/pkgs/data/misc/mime-types/default.nix
@@ -4,7 +4,7 @@ let
   version = "9";
 in fetchzip rec {
   name = "mime-types-${version}";
-  url = "https://mirrors.kernel.org/gentoo/distfiles/${name}.tar.bz2";
+  url = "https://oss.neverware.com/app-misc/mime-types/${name}.tar.bz2";
   postFetch = ''
     mkdir -p $out/etc
     tar xjvf $downloadedFile --directory=$out/etc --strip-components=1
