From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/applications/graphics/figma/default.nix
Date: Wed, 01 Sep 2021 14:01:47 +0000
Message-ID: <136387.patch.2cc7f5d53f0b@nixpkgs.nixlore.dev>
In-Reply-To: <136387@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387/commits/2cc7f5d53f0b4e6d1b1c968caa6e84ddb6933954
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/figma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
index bce1ec570cbe..7222e8f08760 100644
--- a/pkgs/applications/graphics/figma/default.nix
+++ b/pkgs/applications/graphics/figma/default.nix
@@ -110,8 +110,8 @@ let
   };
 
 in stdenv.mkDerivation {
+  pname = "figma";
   inherit version;
-  name = "figma";
   src = builtins.path { path = ./.; };
   nativeBuildInputs = [ figma-fhs ];
   installPhase = ''
