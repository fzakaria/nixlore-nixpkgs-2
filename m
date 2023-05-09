From: "Romeo Disca" <romeo.disca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync-v3: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 09 May 2023 19:06:58 +0000
Message-ID: <230932.patch.fd62f6ac9bf9@nixpkgs.nixlore.dev>
In-Reply-To: <230932@nixpkgs.nixlore.dev>
References: <230932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230932/commits/fd62f6ac9bf9294e8f5aa5cddf0891de3cdc61d7
X-GitHub-Login: thinkrapido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/v3.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
index 933d2288069a..b121b1c1ec5e 100644
--- a/pkgs/applications/networking/insync/v3.nix
+++ b/pkgs/applications/networking/insync/v3.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "insync";
-  version = "3.3.5.40925";
+  version = "3.8.5.50499";
 
   src = fetchurl {
-    url = "http://s.insynchq.com/builds/${pname}_${version}-focal_amd64.deb";
-    sha256 = "sha256-lYlG/8d7teX98F5eDxm4EdBfFs7Sz3Td4kKLC6KZqnQ=";
+    url = "https://cdn.insynchq.com/builds/linux/${pname}_${version}-focal_amd64.deb";
+    hash = "sha256-CtDwU0Cey12kDjEX+Y9x7pfKNARfKDopWsDVRaA1Zts=";
   };
 
   postPatch = ''
@@ -78,7 +78,5 @@ stdenv.mkDerivation rec {
 
      There is a 15-day free trial, and it is a paid application after that.
     '';
-    # download URL removed
-    broken = true;
   };
 }
