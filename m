From: "Mikolaj Galkowski" <mikolaj.galkowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add missing dependency (cacert)
Date: Thu, 05 Aug 2021 06:21:38 +0000
Message-ID: <132737.patch.a1de1fc28b27@nixpkgs.nixlore.dev>
In-Reply-To: <132737@nixpkgs.nixlore.dev>
References: <132737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132737/commits/a1de1fc28b27da87a84a0b4c9128972ac4a48193
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unityhub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index 27453ed5988a..e60e0b77331b 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -13,7 +13,7 @@ in appimageTools.wrapType2 rec {
     libX11 libXcursor libXdamage libXfixes libXrender libXi
     libXcomposite libXext libXrandr libXtst libSM libICE libxcb
 
-    libselinux pciutils libpulseaudio libxml2 icu clang
+    libselinux pciutils libpulseaudio libxml2 icu clang cacert
   ]);
 
   profile = ''
