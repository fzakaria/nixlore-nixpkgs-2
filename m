From: =?utf-8?q?Leiser_Fern=C3=A1ndez_Gallo?= <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix format
Date: Wed, 16 Mar 2022 20:20:03 +0000
Message-ID: <164489.patch.fbc2eeb1af1c@nixpkgs.nixlore.dev>
In-Reply-To: <164489@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489/commits/fbc2eeb1af1c8d001526c49e71e35ea134bbe27b
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/glslviewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
index f54e9563ef0c..81c581877976 100644
--- a/pkgs/development/tools/glslviewer/default.nix
+++ b/pkgs/development/tools/glslviewer/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
       rev = version;
       sha256 = "sha256-Jrj8WlKrkPpmME50oVcZLQZs0bqbODAYibLJGPF7ock=";
   };
-  nativeBuildInputs = [cmake ninja];
+  nativeBuildInputs = [ cmake ninja ];
   buildInputs = [
       libX11
       libXrandr
