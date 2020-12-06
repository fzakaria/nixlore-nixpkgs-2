From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.stdint: 0.6.0 -> 0.7.0
Date: Sun, 06 Dec 2020 14:49:18 +0000
Message-ID: <106072.patch.cc70e2ef6cad@nixpkgs.nixlore.dev>
In-Reply-To: <106072@nixpkgs.nixlore.dev>
References: <106072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106072/commits/cc70e2ef6cad5b627adf42217c8ff8ba1de59dfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/stdint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/stdint/default.nix b/pkgs/development/ocaml-modules/stdint/default.nix
index bffef61956e2..d7a490e7babc 100644
--- a/pkgs/development/ocaml-modules/stdint/default.nix
+++ b/pkgs/development/ocaml-modules/stdint/default.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "stdint";
-  version = "0.6.0";
+  version = "0.7.0";
 
   minimumOCamlVersion = "4.07";
 
@@ -10,7 +10,7 @@ buildDunePackage rec {
     owner = "andrenth";
     repo = "ocaml-stdint";
     rev = version;
-    sha256 = "19ccxs0vij81vyc9nqc9kbr154ralb9dgc2y2nr71a5xkx6xfn0y";
+    sha256 = "05zpayczrq9668ci20b2ynsjcjp0wnzb1avfpsqzp4n0mb1mhgdl";
   };
 
   meta = {
