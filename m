From: "Felix Leitz" <felix.leitz92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrysalis: 0.12.0 -> 0.13.2
Date: Thu, 07 Sep 2023 16:34:02 +0000
Message-ID: <253883.patch.96ef9259a96b@nixpkgs.nixlore.dev>
In-Reply-To: <253883@nixpkgs.nixlore.dev>
References: <253883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253883/commits/96ef9259a96bde6183f0d68c811ac086a1b953ce
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/chrysalis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
index d5b35fc04ce4..45af3a6d3b9d 100644
--- a/pkgs/applications/misc/chrysalis/default.nix
+++ b/pkgs/applications/misc/chrysalis/default.nix
@@ -2,15 +2,15 @@
 
 let
   pname = "chrysalis";
-  version = "0.12.0";
+  version = "0.13.2";
 in appimageTools.wrapAppImage rec {
   name = "${pname}-${version}-binary";
 
   src = appimageTools.extract {
     inherit name;
     src = fetchurl {
-      url = "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
-      sha256 = "sha256-sQoEO1UII4Gbp7UbHCCyejsd94lkBbi93TH325EamFc=";
+      url = "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}-x64.AppImage";
+      sha256 = "sha256-PW0cvH+8iCCuId3NJTiJjD3QdXm3+mn/TJhofTWATCg=";
     };
   };
 
