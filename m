From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] ocamlPackages.secp256k1: use Dune 3
Date: Tue, 02 May 2023 14:29:04 +0000
Message-ID: <229481.patch.c7cea919e720@nixpkgs.nixlore.dev>
In-Reply-To: <229481@nixpkgs.nixlore.dev>
References: <229481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229481/commits/c7cea919e720b19d3bbbe66d8bb761fbdeb4ef87
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/secp256k1/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/secp256k1/default.nix b/pkgs/development/ocaml-modules/secp256k1/default.nix
index 00233beefd94..73a48f9c4de4 100644
--- a/pkgs/development/ocaml-modules/secp256k1/default.nix
+++ b/pkgs/development/ocaml-modules/secp256k1/default.nix
@@ -4,6 +4,8 @@ buildDunePackage rec {
   pname = "secp256k1";
   version = "0.4.4";
 
+  duneVersion = "3";
+
   src = fetchFromGitHub {
     owner = "dakk";
     repo = "secp256k1-ml";
