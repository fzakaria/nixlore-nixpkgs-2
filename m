From: "Marek Generowicz" <generowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 2.46.2 -> 2.47.0
Date: Mon, 12 Sep 2022 10:30:09 +0000
Message-ID: <190909.patch.5b79100cadb9@nixpkgs.nixlore.dev>
In-Reply-To: <190909@nixpkgs.nixlore.dev>
References: <190909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190909/commits/5b79100cadb9c802d65a84a278a901343a1c53e7
X-GitHub-Login: MGenerowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ledger-live-desktop: 2.46.2 -> 2.47.0
---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 10c95a91eda2..e85cb9d28dab 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.46.2";
+  version = "2.47.0";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-fSfES+6+LCRTLdOy3RJaHzv0zRXkqT+0Rsdt2kSeU18=";
+    hash = "sha256-KmNiyWF74hHLLu+uQDiFAMJJvyU/rgyrBhh6O6iMVIg=";
   };
 
   appimageContents = appimageTools.extractType2 {
