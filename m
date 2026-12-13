From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ipopt: fix typo in strictDeps
Date: Sun, 13 Dec 2026 11:35:10 +0000
Message-ID: <601807.patch.ed476bbd6868@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/ed476bbd686891e8fe5c81f39a770493a55144a4
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113510.jsgJ501WULv0q4eyXWzvdpYkYt4n_1n0kWmXv5aN2Og@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id4c0e6c2291d5a32f5d280f43b1fe5086a6a6964
---
 pkgs/by-name/ip/ipopt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
index a32442a52d70..de3435c69dbc 100644
--- a/pkgs/by-name/ip/ipopt/package.nix
+++ b/pkgs/by-name/ip/ipopt/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.14.20";
 
   __structuredAttrs = true;
-  srictDeps = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "coin-or";
