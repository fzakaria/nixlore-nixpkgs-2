From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/katago/default.nix
Date: Mon, 21 Mar 2022 09:54:35 +0000
Message-ID: <165090.patch.8819350d8294@nixpkgs.nixlore.dev>
In-Reply-To: <165090@nixpkgs.nixlore.dev>
References: <165090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165090/commits/8819350d8294fb5391e0118ca8d13df8664355be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OmnipotentEntity <OmnipotentEntity@gmail.com>
---
 pkgs/games/katago/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
index cf34857fa94c..3265f3d63382 100644
--- a/pkgs/games/katago/default.nix
+++ b/pkgs/games/katago/default.nix
@@ -30,7 +30,7 @@ assert !enableGPU -> (
 stdenv.mkDerivation rec {
   pname = "katago";
   version = "1.11.0";
-  githash = "ff49d04ad6bcfa056c63492439a41e2f3bce0847";
+  githash = "d8d0cd76cf73df08af3d7061a639488ae9494419";
 
   src = fetchFromGitHub {
     owner = "lightvector";
