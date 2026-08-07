From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] material-cursors: fix version date
Date: Fri, 07 Aug 2026 01:26:06 +0000
Message-ID: <550063.patch.c74159608cbb@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/c74159608cbbb01c8d97dd9afac956da1ce0298b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807012606.26m7ciXEnYBDuSazyEGfuQkRzxTcA_IC-YDUS2Rol78@z>

https://github.com/varlesh/material-cursors/commit/2a5f302fefe04678c421473bed636b4d87774b4a was made at 2022-08-17
---
 pkgs/by-name/ma/material-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/material-cursors/package.nix b/pkgs/by-name/ma/material-cursors/package.nix
index eba08e2b51b8..20aba28715ae 100644
--- a/pkgs/by-name/ma/material-cursors/package.nix
+++ b/pkgs/by-name/ma/material-cursors/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "material-cursors";
-  version = "0-unstable-2023-11-30";
+  version = "0-unstable-2022-08-17";
 
   src = fetchFromGitHub {
     owner = "varlesh";
