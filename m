From: =?utf-8?q?Rasmus_Pr=C3=A9centh?= <rasmus@precenth.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] haskellPackages.glicko: unbreak
Date: Fri, 15 Jan 2021 20:20:03 +0000
Message-ID: <109474.patch.fd215e57cbdb@nixpkgs.nixlore.dev>
In-Reply-To: <109474@nixpkgs.nixlore.dev>
References: <109474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109474/commits/fd215e57cbdbeaf0a5bee3be61ac7c8f62b6fbc2
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the author of the package and fixed the dependencies upstream,
now builds correctly and can be unmarked as broken.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 678ae42060ef..13ada9460eae 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5615,7 +5615,6 @@ broken-packages:
   - GLFW-OGL
   - GLFW-task
   - gli
-  - glicko
   - glider-nlp
   - GLMatrix
   - glob-posix
