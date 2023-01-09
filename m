From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] ocamlPackages.dune-release: use dune 3
Date: Mon, 09 Jan 2023 09:39:45 +0000
Message-ID: <209853.patch.769443e0beb5@nixpkgs.nixlore.dev>
In-Reply-To: <209853@nixpkgs.nixlore.dev>
References: <209853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209853/commits/769443e0beb5c26818153fb5f8f0e932f0f411e0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/dune-release/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index 20aec3d171ff..a2b4ddabafca 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -11,6 +11,7 @@ let runtimeInputs = [ opam findlib git mercurial bzip2 gnutar coreutils ];
 in buildDunePackage rec {
   pname = "dune-release";
   version = "1.6.2";
+  duneVersion = "3";
 
   minimalOCamlVersion = "4.06";
 
