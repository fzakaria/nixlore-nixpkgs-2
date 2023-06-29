From: "Marek Generowicz" <generowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 2.58.0->2.62.2
Date: Thu, 29 Jun 2023 14:22:06 +0000
Message-ID: <240545.patch.9cc0a993ae42@nixpkgs.nixlore.dev>
In-Reply-To: <240545@nixpkgs.nixlore.dev>
References: <240545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240545/commits/9cc0a993ae42801d193e53baec013a548bdfc07d
X-GitHub-Login: MGenerowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ledger-live-desktop: 2.58.0->2.62.2
---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index d2f360e97a1d..23d20ec4db00 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.58.0";
+  version = "2.62.2";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-y9D+RKAB/woYmnu8X0armsVaxu0CWbqZpRiEFcN7rYM=";
+    hash = "sha256-Rb611v2QirGmJ01lZj6F3iHLTPI2eJp5acZDEQ4Ude0==";
   };
 
   appimageContents = appimageTools.extractType2 {
