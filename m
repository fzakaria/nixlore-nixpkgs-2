From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rPackages.CNEr: fix build
Date: Tue, 12 Oct 2021 20:02:59 +0000
Message-ID: <141405.patch.4c96ee566de5@nixpkgs.nixlore.dev>
In-Reply-To: <141405@nixpkgs.nixlore.dev>
References: <141405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141405/commits/4c96ee566de5655f7b9dde5386c41182c90254bd
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 09d18dcb6b9c..d1309024613e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -515,6 +515,7 @@ let
     csaw = with pkgs; [ zlib.dev curl ];
     DirichletMultinomial = with pkgs; [ gsl ];
     DiffBind = with pkgs; [ zlib.dev ];
+    CNEr = with pkgs; [ zlib ];
   };
 
   packagesRequiringX = [
