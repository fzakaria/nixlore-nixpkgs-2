From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] spasm-ng: fix version date
Date: Fri, 07 Aug 2026 01:27:32 +0000
Message-ID: <550063.patch.369fdd7a93f3@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/369fdd7a93f3fb1bbd56777c6d8b0c2886380971
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alberthdev/spasm-ng/commit/5f0786d38f064835be674d4b7df42969967bb73c was made at 2022-07-03
---
 pkgs/by-name/sp/spasm-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spasm-ng/package.nix b/pkgs/by-name/sp/spasm-ng/package.nix
index ec1d010d78de..8c8d9ab82df8 100644
--- a/pkgs/by-name/sp/spasm-ng/package.nix
+++ b/pkgs/by-name/sp/spasm-ng/package.nix
@@ -12,7 +12,7 @@
 stdenv.mkDerivation {
   pname = "spasm-ng";
 
-  version = "0.5-beta.3-unstable-2022-07-05";
+  version = "0.5-beta.3-unstable-2022-07-03";
 
   src = fetchFromGitHub {
     owner = "alberthdev";
