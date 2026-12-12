From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipopt: fix typo in strictDeps
Date: Sat, 12 Dec 2026 23:39:13 +0000
Message-ID: <601595.patch.6293a82f8382@nixpkgs.nixlore.dev>
In-Reply-To: <601595@nixpkgs.nixlore.dev>
References: <601595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601595/commits/6293a82f8382bbc3f43d010fba6eddf7b956fdd2
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
