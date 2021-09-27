From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] rPackages.Rbowtie: fix build
Date: Mon, 27 Sep 2021 08:23:41 +0000
Message-ID: <139609.patch.ff0b840c6ca7@nixpkgs.nixlore.dev>
In-Reply-To: <139609@nixpkgs.nixlore.dev>
References: <139609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139609/commits/ff0b840c6ca7a1294952e403377cafb71f191a00
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c76eb1b2b2e9..ae9e78cdb431 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -474,6 +474,7 @@ let
     bio3d = with pkgs; [ zlib.dev ];
     arrangements = with pkgs; [ gmp.dev ];
     spp = with pkgs; [ zlib.dev ];
+    Rbowtie = with pkgs; [ zlib.dev ];
   };
 
   packagesRequireingX = [
