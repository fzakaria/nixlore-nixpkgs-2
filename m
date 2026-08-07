From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] dnsmap: fix version date
Date: Fri, 07 Aug 2026 01:26:20 +0000
Message-ID: <550063.patch.3cf4feb6cb6c@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/3cf4feb6cb6c1528f749157f9349ea347c8ffea6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/resurrecting-open-source-projects/dnsmap/commit/b5b4b1a7764e141f2551584d9fad3a973951eafe was made at 2024-03-06
---
 pkgs/by-name/dn/dnsmap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dnsmap/package.nix b/pkgs/by-name/dn/dnsmap/package.nix
index 1d72d26f2390..30f12c1323ab 100644
--- a/pkgs/by-name/dn/dnsmap/package.nix
+++ b/pkgs/by-name/dn/dnsmap/package.nix
@@ -9,7 +9,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "dnsmap";
   tag = "0.36";
-  version = "${finalAttrs.tag}-unstable-2024-08-20";
+  version = "${finalAttrs.tag}-unstable-2024-03-06";
 
   src = fetchFromGitHub {
     owner = "resurrecting-open-source-projects";
