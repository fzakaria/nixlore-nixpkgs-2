From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] positron-bin: 2026.11.1-4 -> 2026.12.0-353
Date: Sat, 12 Dec 2026 20:09:33 +0000
Message-ID: <601517.patch.97e2adf7a7d5@nixpkgs.nixlore.dev>
In-Reply-To: <601517@nixpkgs.nixlore.dev>
References: <601517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601517/commits/97e2adf7a7d53f81926872e1d189587b5ab08975
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 2e3ee1f66a71..f2d2da40e502 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -32,7 +32,7 @@
 }:
 let
   pname = "positron-bin";
-  version = "2026.11.1-4";
+  version = "2026.12.0-353";
 in
 stdenv.mkDerivation {
   dontFixup = stdenv.hostPlatform.isDarwin;
@@ -42,17 +42,17 @@ stdenv.mkDerivation {
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/mac/arm64/Positron-${version}-arm64.dmg";
-        hash = "sha256-UGF/E5BoDyqfEhBEYwLfMlJ5+jE/81Wv5mRCFwtiVH0=";
+        hash = "sha256-2+jj7vPK8BdaznPTsNc7TXo7IiZlbtZk7DAEJ/aubyI=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/arm64/Positron-${version}-arm64.deb";
-        hash = "sha256-5rjkfF3UOEmezcRMGqmPlst7RM+OeaMazpF8jQoHiGc=";
+        hash = "sha256-HzTk3hPRtgZY2LMTfR+9RBSBbja0pvTgDPoEFSwc6XI=";
       }
     else
       fetchurl {
         url = "https://cdn.posit.co/positron/releases/deb/x86_64/Positron-${version}-x64.deb";
-        hash = "sha256-NWmBXtVAg63YGnhW+BszotZLPI40nisM/4FU2PvykQY=";
+        hash = "sha256-al6NgV1V70QKXg4guXKkjVN4/NIqz+zNckthC5fWh4s=";
       };
 
   buildInputs = [
