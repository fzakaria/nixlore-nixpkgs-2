From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] ocamlPackages.telegraml: use dune 3
Date: Mon, 09 Jan 2023 09:39:49 +0000
Message-ID: <209853.patch.b562bb30d95c@nixpkgs.nixlore.dev>
In-Reply-To: <209853@nixpkgs.nixlore.dev>
References: <209853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209853/commits/b562bb30d95c0cd1628f56181074a4812aef2686
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/telegraml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/telegraml/default.nix b/pkgs/development/ocaml-modules/telegraml/default.nix
index 9fed705ce3ee..1aca2da2974c 100644
--- a/pkgs/development/ocaml-modules/telegraml/default.nix
+++ b/pkgs/development/ocaml-modules/telegraml/default.nix
@@ -10,6 +10,7 @@
 buildDunePackage rec {
   pname = "telegraml";
   version = "unstable-2021-06-17";
+  duneVersion = "3";
 
   src = fetchFromGitHub {
     owner = "nv-vn";
