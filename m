From: "Marek Generowicz" <generowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ledger-live-desktop: 2.57.0->2.58.0
Date: Fri, 12 May 2023 11:19:43 +0000
Message-ID: <231455.patch.fac13da65cac@nixpkgs.nixlore.dev>
In-Reply-To: <231455@nixpkgs.nixlore.dev>
References: <231455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231455/commits/fac13da65cac5f54ac7d2422baedaeb8ee264302
X-GitHub-Login: MGenerowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ledger-live-desktop: 2.57.0->2.58.0
---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index c872875a76d3..d2f360e97a1d 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -6,7 +6,7 @@ let
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "ssha256-y9D+RKAB/woYmnu8X0armsVaxu0CWbqZpRiEFcN7rYM=";
+    hash = "sha256-y9D+RKAB/woYmnu8X0armsVaxu0CWbqZpRiEFcN7rYM=";
   };
 
   appimageContents = appimageTools.extractType2 {
