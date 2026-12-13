From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yash: 2.61 -> 2.62
Date: Sun, 13 Dec 2026 18:28:52 +0000
Message-ID: <601962.patch.e355d7e86b51@nixpkgs.nixlore.dev>
In-Reply-To: <601962@nixpkgs.nixlore.dev>
References: <601962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601962/commits/e355d7e86b510697ff813b1e6c5f6664aacbc4fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yash/package.nix b/pkgs/by-name/ya/yash/package.nix
index faf8dca5497d..9e1348fc90b8 100644
--- a/pkgs/by-name/ya/yash/package.nix
+++ b/pkgs/by-name/ya/yash/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yash";
-  version = "2.61";
+  version = "2.62";
 
   src = fetchFromGitHub {
     owner = "magicant";
     repo = "yash";
     rev = finalAttrs.version;
-    hash = "sha256-ih5BXzhG/DNeWghptXXTXVbZLT63AE8blWTzzfssqXU=";
+    hash = "sha256-cEUhApBCRMltysOQnvAQ57Z3aIs8yxg3X4bbQUw+KIk=";
   };
 
   strictDeps = true;
