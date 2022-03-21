From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/udis86/default.nix
Date: Mon, 21 Mar 2022 21:32:07 +0000
Message-ID: <165177.patch.d0f7b4d118ce@nixpkgs.nixlore.dev>
In-Reply-To: <165177@nixpkgs.nixlore.dev>
References: <165177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165177/commits/d0f7b4d118cecc1a46107df0de24ae15f89bf66e
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/udis86/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/udis86/default.nix b/pkgs/development/tools/udis86/default.nix
index 0e6c1e88e2fd..aec41c7c97a6 100644
--- a/pkgs/development/tools/udis86/default.nix
+++ b/pkgs/development/tools/udis86/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "vmt";
-    repo = pname;
+    repo = "udis86";
     rev = "56ff6c87c11de0ffa725b14339004820556e343d";
     hash = "sha256-bmm1rgzZeStQJXEmcT8vnplsnmgN3LJlYs7COmqsDU8=";
   };
