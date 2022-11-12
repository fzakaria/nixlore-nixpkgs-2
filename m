From: "Edd Steel" <edward@treasure-data.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wavebox: 10.110.26-2 -> 10.114.26-2
Date: Sat, 12 Nov 2022 20:47:09 +0000
Message-ID: <200938.patch.115710e54d2a@nixpkgs.nixlore.dev>
In-Reply-To: <200938@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938/commits/115710e54d2aace668840c1ee2e02a2e5963e0b2
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wavebox/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index 78f7e125b956..3d0ea6353d48 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -18,7 +18,7 @@
 }:
 
 let
-  version = "10.110.26-2";
+  version = "10.114.26-2";
   desktopItem = makeDesktopItem rec {
     name = "Wavebox";
     exec = "wavebox";
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
   inherit version;
   src = fetchurl {
     url = "https://download.wavebox.app/stable/linux/tar/${tarball}";
-    sha256 = "04fnnqbyq8fd4wh61lwx3j32lilqannblxxkjha0h1qn4qvr9pj9";
+    sha256 = "1yk664zgahjg6n98n3kc9avcay0nqwcyq8wq231p7kvd79zazk0r";
   };
 
   # don't remove runtime deps
