From: "Edd Steel" <edward@treasure-data.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wavebox: 10.108.19-2 -> 10.110.26-2
Date: Sat, 12 Nov 2022 20:47:08 +0000
Message-ID: <200938.patch.541c6336e3ad@nixpkgs.nixlore.dev>
In-Reply-To: <200938@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938/commits/541c6336e3ad4656e906d944deb3436f2cf91601
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wavebox/default.nix        | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index c67e2e114e18..78f7e125b956 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -18,8 +18,7 @@
 }:
 
 let
-  version = "10.108.19-2";
-
+  version = "10.110.26-2";
   desktopItem = makeDesktopItem rec {
     name = "Wavebox";
     exec = "wavebox";
@@ -37,7 +36,7 @@ stdenv.mkDerivation {
   inherit version;
   src = fetchurl {
     url = "https://download.wavebox.app/stable/linux/tar/${tarball}";
-    sha256 = "sha256-VI2/qhD5EK3e00lexcsGXt72Vm6ncVNqMkUmGbDATWc=";
+    sha256 = "04fnnqbyq8fd4wh61lwx3j32lilqannblxxkjha0h1qn4qvr9pj9";
   };
 
   # don't remove runtime deps
