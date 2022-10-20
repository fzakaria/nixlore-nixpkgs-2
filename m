From: "Marek Generowicz" <generowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 2.48.0 -> 2.49.0
Date: Thu, 20 Oct 2022 11:05:26 +0000
Message-ID: <196913.patch.922ea942d16f@nixpkgs.nixlore.dev>
In-Reply-To: <196913@nixpkgs.nixlore.dev>
References: <196913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196913/commits/922ea942d16f36acf922a7f1036067aa9bd3649b
X-GitHub-Login: MGenerowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ledger-live-desktop: 2.48.0 -> 2.49.0
---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 019aefcff3ff..4d2f727193ec 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.48.0";
+  version = "2.49.0";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-U5QOr76OMTABVb5kteB0FP3igwpXqh9q5XL7aY92UqI=";
+    hash = "sha256-5HrPeLeMPh6hc1OLZVSPWMSV+ZwjgQyUmFCW+ZyYdCA=";
   };
 
   appimageContents = appimageTools.extractType2 {
