From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] blockstream-electrs: fix version date
Date: Fri, 07 Aug 2026 01:27:28 +0000
Message-ID: <550063.patch.fce5be7b4c43@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/fce5be7b4c43345c8050a1022f719274e44d61e5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Blockstream/electrs/commit/503b740cce2133fd07f451cbe93249a4e092b300 was made at 2026-04-27
---
 pkgs/by-name/bl/blockstream-electrs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
index 1db509d16d2a..210ccd4dcb77 100644
--- a/pkgs/by-name/bl/blockstream-electrs/package.nix
+++ b/pkgs/by-name/bl/blockstream-electrs/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "blockstream-electrs";
-  version = "0.4.1-unstable-2026-04-20";
+  version = "0.4.1-unstable-2026-04-27";
 
   src = fetchFromGitHub {
     owner = "Blockstream";
