From: "Marek Generowicz" <generowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 2.60.0->2.62.2
Date: Thu, 29 Jun 2023 14:29:14 +0000
Message-ID: <240546.patch.e7efe3c4d89d@nixpkgs.nixlore.dev>
In-Reply-To: <240546@nixpkgs.nixlore.dev>
References: <240546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240546/commits/e7efe3c4d89dd64f45b1e88c139028a14942d38a
X-GitHub-Login: MGenerowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ledger-live-desktop: 2.60.0->2.62.2
---
 .../applications/blockchains/ledger-live-desktop/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 8531456a73d3..858931058fce 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,13 +2,14 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.60.0";
+  version = "2.62.2";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-dR6F6elUxZW3EuH71d5P9SOSDq5f5lAsYnrfWrsj2KA=";
+    hash = "sha256-Rb611v2QirGmJ01lZj6F3iHLTPI2eJp5acZDEQ4Ude0==";
   };
 
+
   appimageContents = appimageTools.extractType2 {
     inherit pname version src;
   };
