From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/typesetting/htmldoc/default.nix
Date: Mon, 12 Apr 2021 13:12:48 +0000
Message-ID: <119226.patch.db8813af52b9@nixpkgs.nixlore.dev>
In-Reply-To: <119226@nixpkgs.nixlore.dev>
References: <119226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119226/commits/db8813af52b9e0c30344cb4843c16646c8e7002f
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/htmldoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
index c87cc5459b50..740d16c73df3 100644
--- a/pkgs/tools/typesetting/htmldoc/default.nix
+++ b/pkgs/tools/typesetting/htmldoc/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, zlib, libpng, SystemConfiguration, Foundation }:
 
 stdenv.mkDerivation rec {
-  version = "1.9.11";
   pname = "htmldoc";
+  version = "1.9.11";
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "htmldoc";
