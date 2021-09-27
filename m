From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] rPackages.arrangements: fix build
Date: Mon, 27 Sep 2021 08:23:38 +0000
Message-ID: <139609.patch.17ffaf2a07c5@nixpkgs.nixlore.dev>
In-Reply-To: <139609@nixpkgs.nixlore.dev>
References: <139609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139609/commits/17ffaf2a07c561ebb4703ffc78d62c503b8af643
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0dc2c5b19588..4eee9e1eccd1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -472,6 +472,7 @@ let
     qpdf = with pkgs; [ libjpeg.dev zlib.dev ];
     vcfR = with pkgs; [ zlib.dev ];
     bio3d = with pkgs; [ zlib.dev ];
+    arrangements = with pkgs; [ gmp.dev ];
   };
 
   packagesRequireingX = [
