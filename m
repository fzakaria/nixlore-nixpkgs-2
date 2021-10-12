From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rPackages.DirichletMultinomial: fix build
Date: Tue, 12 Oct 2021 20:02:56 +0000
Message-ID: <141405.patch.a644e88ab4f9@nixpkgs.nixlore.dev>
In-Reply-To: <141405@nixpkgs.nixlore.dev>
References: <141405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141405/commits/a644e88ab4f997879e5d9d0dfd9213e125be9973
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1669162c5295..c714d9a571f9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -513,6 +513,7 @@ let
     Rbowtie = with pkgs; [ zlib.dev ];
     gaston = with pkgs; [ zlib.dev ];
     csaw = with pkgs; [ zlib.dev curl ];
+    DirichletMultinomial = with pkgs; [ gsl ];
   };
 
   packagesRequiringX = [
