From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mupdf: 1.23.0 -> 1.23.4
Date: Wed, 11 Oct 2023 15:07:54 +0000
Message-ID: <260457.patch.19eeee6e8940@nixpkgs.nixlore.dev>
In-Reply-To: <260457@nixpkgs.nixlore.dev>
References: <260457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260457/commits/19eeee6e8940e16587b447d25966482830556ea6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: R. Ryantm <ryantm-bot@ryantm.com>
Co-authored-by: R. RyanTM <ryantm-bot@ryantm.com>
---
 pkgs/by-name/mu/mupdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 527a8cfcac13..eced1adf9d81 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -56,11 +56,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mupdf";
-  version = "1.23.0";
+  version = "1.23.4";
 
   src = fetchurl {
     url = "https://mupdf.com/downloads/archive/mupdf-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-3kFAaS5pMULDEeAwrBVuOO4XXXq2wb4QxcmuljhGFk4=";
+    hash = "sha256-3rA0ej+c4JZ2EdR5qKB7V+LHMLCq8J3OKO5Bq7msSDg=";
   };
 
   patches = [
