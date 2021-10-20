From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] rPackages.DiffBind: fix build
Date: Wed, 20 Oct 2021 10:50:02 +0000
Message-ID: <142333.patch.0e6a38a1b077@nixpkgs.nixlore.dev>
In-Reply-To: <142333@nixpkgs.nixlore.dev>
References: <142333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142333/commits/0e6a38a1b077fdc842edb437510934869797abc3
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c714d9a571f9..5053d9517676 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -514,6 +514,7 @@ let
     gaston = with pkgs; [ zlib.dev ];
     csaw = with pkgs; [ zlib.dev curl ];
     DirichletMultinomial = with pkgs; [ gsl ];
+    DiffBind = with pkgs; [ zlib.dev ];
   };
 
   packagesRequiringX = [
