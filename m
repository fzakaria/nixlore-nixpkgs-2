From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psi-plus: 1.5.1520 -> 1.5.1549
Date: Fri, 09 Jul 2021 23:44:29 +0000
Message-ID: <129802.patch.adb8717a0da2@nixpkgs.nixlore.dev>
In-Reply-To: <129802@nixpkgs.nixlore.dev>
References: <129802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129802/commits/adb8717a0da224d158b7f4334f42c8ae2c2712e5
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c921b5f52632acc72f30b2582f9e387a97795fba)
---
 .../networking/instant-messengers/psi-plus/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index c180cdb4e01f..6c7cdf675e64 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -11,13 +11,13 @@
 
 mkDerivation rec {
   pname = "psi-plus";
-  version = "1.5.1520";
+  version = "1.5.1549";
 
   src = fetchFromGitHub {
     owner = "psi-plus";
     repo = "psi-plus-snapshots";
     rev = version;
-    sha256 = "0cj811qv0n8xck2qrnps2ybzrpvyjqz7nxkyccpaivq6zxj6mc12";
+    sha256 = "0jpv6qzfg6xjwkrnci7fav27nxm174i9l5g4vmsbchqpwfk90z2m";
   };
 
   cmakeFlags = [
