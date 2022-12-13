From: "Marek Generowicz" <generowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ledger-live-desktop: 2.50.0 -> 2.50.1
Date: Tue, 13 Dec 2022 09:12:26 +0000
Message-ID: <205889.patch.107ff4b2b428@nixpkgs.nixlore.dev>
In-Reply-To: <205889@nixpkgs.nixlore.dev>
References: <205889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205889/commits/107ff4b2b42871d4932b2a27f2283e53a0ad48aa
X-GitHub-Login: MGenerowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ledger-live-desktop: 2.50.0 -> 2.50.1
---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 86815bd55bab..8031ef85c9fa 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.50.0";
+  version = "2.50.1";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-Xh0UwE2rgFmUI4mx/PHqhRkgw51/CuNPxrsxI9al2E8=";
+    hash = "sha256-XozXMUgjMYKXh6L5mFF+z3v68mhYXhWAY5czmHPoRuY=";
   };
 
   appimageContents = appimageTools.extractType2 {
