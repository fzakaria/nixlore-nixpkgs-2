From: "Prasurjya Pran Borah" <96339995+iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: add iamppborah as maintainer
Date: Sat, 12 Dec 2026 19:18:12 +0000
Message-ID: <601489.patch.e0aeea349349@nixpkgs.nixlore.dev>
In-Reply-To: <601489@nixpkgs.nixlore.dev>
References: <601489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601489/commits/e0aeea349349c87873a08f88acc3f6abd9e8c2e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2ed522ad1e29fdf7480d0663d12066a77f8f58c)
---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index f1a586e276e7..2b593544626e 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -54,6 +54,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       iivusly
       airopi
+      iamppborah
     ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
