From: "Guilherme" <guilhermehas@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changed ledger-live from 2.49.0 to 2.49.1
Date: Thu, 20 Oct 2022 01:51:14 +0000
Message-ID: <196856.patch.fc32b41da70a@nixpkgs.nixlore.dev>
In-Reply-To: <196856@nixpkgs.nixlore.dev>
References: <196856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196856/commits/fc32b41da70a5f3c21dfb83d9b74da364c8c9358
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 4d2f727193ec..83e6f6c029d0 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.49.0";
+  version = "2.49.1";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-5HrPeLeMPh6hc1OLZVSPWMSV+ZwjgQyUmFCW+ZyYdCA=";
+    hash = "sha256-A5moYrWGLWP+VljkwZWiLBG0njFHPXwHydH33N2wNaw=";
   };
 
   appimageContents = appimageTools.extractType2 {
