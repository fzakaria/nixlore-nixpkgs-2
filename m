From: "Sania" <103497280+tksldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update fetchurl params
Date: Tue, 28 Feb 2023 18:02:54 +0000
Message-ID: <218847.patch.7b429af0b6c0@nixpkgs.nixlore.dev>
In-Reply-To: <218847@nixpkgs.nixlore.dev>
References: <218847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218847/commits/7b429af0b6c010f202e82b9fe0851db332e3c03a
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 29ea72210989..0aeb5e006279 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       "https://curl.haxx.se/download/curl-${finalAttrs.version}.tar.bz2"
       "https://github.com/curl/curl/releases/download/curl-${finalAttrs.version}/curl-${finalAttrs.version}.tar.bz2"
     ];
-    hash = "sha256-XW4Sh2G3EQlG0Sdq/28PJm8rcm9eYZ9+CgV6R0FV8wc=";
+    sha256 = "sha256-XW4Sh2G3EQlG0Sdq/28PJm8rcm9eYZ9+CgV6R0FV8wc=";
   };
 
   patches = [
