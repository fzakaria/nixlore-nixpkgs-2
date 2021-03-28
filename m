From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/jq/default.nix
Date: Sun, 28 Mar 2021 16:51:46 +0000
Message-ID: <117895.patch.f81b3cd9b59a@nixpkgs.nixlore.dev>
In-Reply-To: <117895@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895/commits/f81b3cd9b59a2fc86515bbc9f1db18539d9f4678
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jq/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index ffee67e56dec..39819db47def 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -15,8 +15,7 @@ stdenv.mkDerivation rec {
   patches = [
     (fetchpatch {
       name = "fix-tests-when-building-without-regex-supports.patch";
-      url =
-        "https://github.com/stedolan/jq/pull/2292/commits/f6a69a6e52b68a92b816a28eb20719a3d0cb51ae.patch";
+      url = "https://github.com/stedolan/jq/pull/2292/commits/f6a69a6e52b68a92b816a28eb20719a3d0cb51ae.patch";
       sha256 = "pTM5FZ6hFs5Rdx+W2dICSS2lcoLY1Q//Lan3Hu8Gr58=";
     })
   ];
