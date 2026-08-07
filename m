From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] couchdb-dump: fix version date
Date: Fri, 07 Aug 2026 01:27:07 +0000
Message-ID: <550063.patch.49d0941735c7@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/49d0941735c7b22ed2cc3d9ddf1c4afc31eae79a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/danielebailo/couchdb-dump/commit/f59fa242d34e505cb22ecb2ad1ffba0f6402978c was made at 2021-06-24
---
 pkgs/by-name/co/couchdb-dump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/couchdb-dump/package.nix b/pkgs/by-name/co/couchdb-dump/package.nix
index 48bed57200b2..c716bf1b9bbf 100644
--- a/pkgs/by-name/co/couchdb-dump/package.nix
+++ b/pkgs/by-name/co/couchdb-dump/package.nix
@@ -13,7 +13,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "couchdb-dump";
-  version = "0-unstable-2021-07-24";
+  version = "0-unstable-2021-06-24";
 
   src = fetchFromGitHub {
     owner = "danielebailo";
