From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] circt: 1.29.0 -> 1.30.0
Date: Tue, 24 Jan 2023 15:15:24 +0000
Message-ID: <212441.patch.fe33f762c16c@nixpkgs.nixlore.dev>
In-Reply-To: <212441@nixpkgs.nixlore.dev>
References: <212441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212441/commits/fe33f762c16ce47901303063c7e755421225262c
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/llvm/circt/releases/tag/firtool-1.30.0
---
 pkgs/development/compilers/circt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index a8e36cbc785f..7bf6a64eeb84 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -13,12 +13,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.29.0";
+  version = "1.30.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    sha256 = "sha256-HsXwh98RZuXvK/KkZ2NAGwWNLxUAQVj+WKzZXd4C4Is=";
+    sha256 = "sha256-VP1QwY/gA8wxjpzbAlEV5r2Q8sTt3K2sGdKmxr6ndB8=";
     fetchSubmodules = true;
   };
 
