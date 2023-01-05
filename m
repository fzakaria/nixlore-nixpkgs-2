From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcotp: 1.2.6 -> 1.2.7
Date: Thu, 05 Jan 2023 13:32:37 +0000
Message-ID: <209162.patch.1d885d66cbd8@nixpkgs.nixlore.dev>
In-Reply-To: <209162@nixpkgs.nixlore.dev>
References: <209162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209162/commits/1d885d66cbd8817963fd188802ae5999c9855a5d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paolostivanin/libcotp/compare/v1.2.6...v1.2.7
---
 pkgs/development/libraries/libcotp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcotp/default.nix b/pkgs/development/libraries/libcotp/default.nix
index 6fb7b3879c20..1d3be35988fd 100644
--- a/pkgs/development/libraries/libcotp/default.nix
+++ b/pkgs/development/libraries/libcotp/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libcotp";
-  version = "1.2.6";
+  version = "1.2.7";
 
   src = fetchFromGitHub {
     owner = "paolostivanin";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-AMLnUFLDL592zcbVN8yaQeOJQWDLUUG+6aKh4paPGlE=";
+    sha256 = "sha256-eONo88l7DtecPuAIDWee9Tj9iQ8xz5p8mDNgkacHA9U=";
   };
 
   buildInputs = [ libbaseencode libgcrypt ];
