From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] _1password-gui: 0.8.5-1 -> 0.8.6-2
Date: Sat, 12 Dec 2020 08:31:32 +0000
Message-ID: <106722.patch.3e14fa18d1b7@nixpkgs.nixlore.dev>
In-Reply-To: <106722@nixpkgs.nixlore.dev>
References: <106722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106722/commits/3e14fa18d1b753ebda31e9e6655e67f40eac1f5d
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://discussions.agilebits.com/discussion/115787/1password-development-preview-0-8-6
(cherry picked from commit 715790e27f767a1b8b3c4581095716e92f426758)
---
 pkgs/tools/security/1password-gui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/1password-gui/default.nix b/pkgs/tools/security/1password-gui/default.nix
index d03f2c551b99..17064cf913e8 100644
--- a/pkgs/tools/security/1password-gui/default.nix
+++ b/pkgs/tools/security/1password-gui/default.nix
@@ -13,11 +13,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "1password";
-  version = "0.8.5-1";
+  version = "0.8.6-2";
 
   src = fetchurl {
     url = "https://onepassword.s3.amazonaws.com/linux/appimage/${pname}-${version}.AppImage";
-    sha256 = "1jardsyxkf7qfhz8jwzwick5r9jf9yjwsdqvmc2rrnrflzzpscm9";
+    sha256 = "1m7sql2y2kj94gr607n48m0h4b3rijyzvxrssyizv75spmxr4d5r";
   };
 
   nativeBuildInputs = [ makeWrapper ];
