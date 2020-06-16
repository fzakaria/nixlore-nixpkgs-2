From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.encore: 0.3 -> 0.4
Date: Tue, 16 Jun 2020 17:51:54 +0000
Message-ID: <90630.patch.d2e41c660144@nixpkgs.nixlore.dev>
In-Reply-To: <90630@nixpkgs.nixlore.dev>
References: <90630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90630/commits/d2e41c660144153f74826c1f196717c236b4b2df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/encore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/encore/default.nix b/pkgs/development/ocaml-modules/encore/default.nix
index ab91117ac082..c4c6496b4108 100644
--- a/pkgs/development/ocaml-modules/encore/default.nix
+++ b/pkgs/development/ocaml-modules/encore/default.nix
@@ -2,10 +2,10 @@
 
 buildDunePackage rec {
   pname = "encore";
-  version = "0.3";
+  version = "0.4";
   src = fetchurl {
     url = "https://github.com/mirage/encore/releases/download/v${version}/encore-v${version}.tbz";
-    sha256 = "05nv6yms5axsmq9cspr7884rz5kirj50izx3vdm89q4yl186qykl";
+    sha256 = "1qknpz9rlkxny48gq5qv1fzglnkparyv8gmz3331zah0c3jgj051";
   };
   propagatedBuildInputs = [ angstrom ke ];
   checkInputs = lib.optional doCheck alcotest;
