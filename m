From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litecoin: unpin boost174
Date: Mon, 05 Jun 2023 14:57:27 +0000
Message-ID: <236101.patch.2bf9901d3ce0@nixpkgs.nixlore.dev>
In-Reply-To: <236101@nixpkgs.nixlore.dev>
References: <236101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236101/commits/2bf9901d3ce0eb2c06a7cb1251ce2a03ba6b201b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83f860c73c09..c2d83d242110 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35988,7 +35988,6 @@ with pkgs;
 
   litecoin  = libsForQt5.callPackage ../applications/blockchains/litecoin {
     inherit (darwin.apple_sdk.frameworks) AppKit;
-    boost = pkgs.boost174;
   };
   litecoind = litecoin.override { withGui = false; };
 
