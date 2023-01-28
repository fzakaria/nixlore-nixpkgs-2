From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sanity check for #213096
Date: Sat, 28 Jan 2023 12:07:05 +0000
Message-ID: <213146.patch.51c3c220994e@nixpkgs.nixlore.dev>
In-Reply-To: <213146@nixpkgs.nixlore.dev>
References: <213146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213146/commits/51c3c220994ec43ec542992e99524af5f662155f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 517cfc03aea5..9d25ed60d341 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -505,7 +505,7 @@ else let
 in
 
 lib.extendDerivation
-  validity.handled
+  true #validity.handled
   ({
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
