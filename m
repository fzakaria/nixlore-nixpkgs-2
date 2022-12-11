From: "Miao ZhiCheng" <miao@decentral.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update insync-v3 url
Date: Sun, 11 Dec 2022 16:45:38 +0000
Message-ID: <205647.patch.9185982bd3e0@nixpkgs.nixlore.dev>
In-Reply-To: <205647@nixpkgs.nixlore.dev>
References: <205647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205647/commits/9185982bd3e0798a89278d4bbe76f41a11b5aa45
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/v3.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
index cf68308176fa..78e3dc907251 100644
--- a/pkgs/applications/networking/insync/v3.nix
+++ b/pkgs/applications/networking/insync/v3.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "insync";
-  version = "3.3.5.40925";
+  version = "3.8.3.50473";
 
   src = fetchurl {
-    url = "http://s.insynchq.com/builds/${pname}_${version}-focal_amd64.deb";
-    sha256 = "sha256-lYlG/8d7teX98F5eDxm4EdBfFs7Sz3Td4kKLC6KZqnQ=";
+    url = "https://cdn.insynchq.com/builds/linux/${pname}_${version}-kinetic_amd64.deb";
+    sha256 = "9f78abea40ca899a2bd1e7439abc93ff3c7b7e791d48b45ea6fb1e17f16f5cfa";
   };
 
   postPatch = ''
@@ -78,7 +78,5 @@ stdenv.mkDerivation rec {
 
      There is a 15-day free trial, and it is a paid application after that.
     '';
-    # download URL removed
-    broken = true;
   };
 }
