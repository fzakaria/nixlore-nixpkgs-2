From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] foomatic-db-engine: fix version date
Date: Fri, 07 Aug 2026 01:27:22 +0000
Message-ID: <550063.patch.f19246397bc2@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/f19246397bc2a398b474c05304d50836ec924d3e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenPrinting/foomatic-db-engine/commit/e4e7b9cd28ba160428f82bc5234559d1f50e5c42 was made at 2026-04-03
---
 pkgs/by-name/fo/foomatic-db-engine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index b2179b863663..d41f34dafeb3 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -18,7 +18,7 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "foomatic-db-engine";
-  version = "0-unstable-2026-04-13";
+  version = "0-unstable-2026-04-03";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
