From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] kcl-language-server: fix version date
Date: Fri, 07 Aug 2026 01:27:13 +0000
Message-ID: <550063.patch.34af13e81b7e@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/34af13e81b7e530bcfe6b44eca36e61ce06c31de
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kcl-lang/kcl/commit/68b4062e1f6b818b2fc64cfc69ef0a692b35943d was made at 2025-10-08
---
 pkgs/by-name/kc/kcl-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
index 375a89b3a8e4..1a0aafacb731 100644
--- a/pkgs/by-name/kc/kcl-language-server/package.nix
+++ b/pkgs/by-name/kc/kcl-language-server/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kcl-language-server";
-  version = "0.11.2-unstable-2025-10-26";
+  version = "0.11.2-unstable-2025-10-08";
 
   src = fetchFromGitHub {
     owner = "kcl-lang";
