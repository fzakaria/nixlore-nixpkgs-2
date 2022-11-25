From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lagrange: 1.13.8 -> 1.14.0
Date: Fri, 25 Nov 2022 21:50:57 +0000
Message-ID: <202924.patch.af91699614ab@nixpkgs.nixlore.dev>
In-Reply-To: <202924@nixpkgs.nixlore.dev>
References: <202924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202924/commits/af91699614abd739fe6d4751acd3cc7d434b6e46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/lagrange/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/lagrange/default.nix b/pkgs/applications/networking/browsers/lagrange/default.nix
index b41f95b0b0cc..d6c061051993 100644
--- a/pkgs/applications/networking/browsers/lagrange/default.nix
+++ b/pkgs/applications/networking/browsers/lagrange/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lagrange";
-  version = "1.13.8";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "skyjake";
     repo = "lagrange";
     rev = "v${version}";
-    sha256 = "sha256-SdncFkMCAY28njw361R70h6gcK0YHSU7AUwf9wzxCRo=";
+    sha256 = "sha256-CRz+sHcOvbX3+DZsDW8It8LTpSg5gAKrxJJLa5pgQLg=";
   };
 
   nativeBuildInputs = [ cmake pkg-config zip ];
