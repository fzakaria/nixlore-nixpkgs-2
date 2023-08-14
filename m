From: "Florian Warzecha" <liketechnik@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] wb32-dfu-updater: apply suggestions from code review
Date: Mon, 14 Aug 2023 16:37:53 +0000
Message-ID: <249156.patch.68c2e23dc6b9@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156/commits/68c2e23dc6b9499893d45cbb619a2b7bebea8a1c
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/wb/wb32-dfu-updater/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wb/wb32-dfu-updater/package.nix b/pkgs/by-name/wb/wb32-dfu-updater/package.nix
index df040c3a7112..fb144b7d6e2b 100644
--- a/pkgs/by-name/wb/wb32-dfu-updater/package.nix
+++ b/pkgs/by-name/wb/wb32-dfu-updater/package.nix
@@ -1,5 +1,4 @@
-{ callPackage
-, lib
+{ lib
 , stdenv
 , fetchFromGitHub
 , cmake
@@ -14,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "WestberryTech";
     repo = finalAttrs.pname;
     rev = finalAttrs.version;
-    sha256 = "sha256-DKsDVO00JFhR9hIZksFVJLRwC6PF9LCRpf++QywFO2w=";
+    hash = "sha256-DKsDVO00JFhR9hIZksFVJLRwC6PF9LCRpf++QywFO2w=";
   };
 
   nativeBuildInputs = [ cmake ];
