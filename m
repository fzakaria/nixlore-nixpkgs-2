From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.spawn: 0.13.0 -> 0.15
Date: Sat, 12 Feb 2022 22:23:46 +0000
Message-ID: <159676.patch.685352d717f6@nixpkgs.nixlore.dev>
In-Reply-To: <159676@nixpkgs.nixlore.dev>
References: <159676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159676/commits/685352d717f651da92980e6a9232486f37f2b57b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index d22a87a92f3f..724de0737cfb 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -773,9 +773,9 @@ with self;
 
   spawn = janePackage {
     pname = "spawn";
-    version = "0.13.0";
+    version = "0.15";
     minimumOCamlVersion = "4.02.3";
-    hash = "1w003k1kw1lmyiqlk58gkxx8rac7dchiqlz6ah7aj7bh49b36ppf";
+    hash = "sha256-F0St42s7veLEEO+RTL+fF1gIWQOw7w7DrL9opW9IWbo=";
     meta.description = "Spawning sub-processes";
     buildInputs = [ ppx_expect ];
     doCheck = false; # tests are broken on NixOS (absolute paths)
