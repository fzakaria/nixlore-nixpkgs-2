From: "Thomas Marchand" <thomas.marchand@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ledger-live-desktop: 2.16.0 -> 2.17.1
Date: Fri, 27 Nov 2020 10:21:00 +0000
Message-ID: <105130.patch.aa7bcf9c1c01@nixpkgs.nixlore.dev>
In-Reply-To: <105130@nixpkgs.nixlore.dev>
References: <105130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105130/commits/aa7bcf9c1c01e71501c73c930a57b7c58649b90f
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/blockchains/ledger-live-desktop/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 4c4f3f2b29e3..a2f0a3f9143b 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,12 +2,12 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.16.0";
+  version = "2.17.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/LedgerHQ/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
-    sha256 = "16z2cy41vxbrvjblj09in6669pks1p9y3rgx8b7afjwf102ba9yi";
+    sha256 = "1r0cl4jfgg0b3zr46bh9dhhg2qgsh3xj99w3ryyjdxydfvychvz8";
   };
 
   appimageContents = appimageTools.extractType2 {
@@ -34,4 +34,3 @@ in appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
   };
 }
-
