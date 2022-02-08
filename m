From: "neirenoir" <blacktaypngs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ledger-live-desktop: 2.37.2 -> 2.38.2
Date: Tue, 08 Feb 2022 19:03:23 +0000
Message-ID: <158690.patch.447e37ac7b8e@nixpkgs.nixlore.dev>
In-Reply-To: <158690@nixpkgs.nixlore.dev>
References: <158690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158690/commits/447e37ac7b8e65e4667e5eb9f028b90f1b8e3845
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index aa2485e1772c..5afdf959cc52 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -7,7 +7,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/LedgerHQ/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-k6Rbxpe5BpRmlE+WL7iiFUtRCs5KlrLH2c3iSucUhqo";
+    hash = "sha256-k6Rbxpe5BpRmlE+WL7iiFUtRCs5KlrLH2c3iSucUhqo=";
   };
 
   appimageContents = appimageTools.extractType2 {
