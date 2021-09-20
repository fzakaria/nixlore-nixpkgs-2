From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] ocamlPackages.stringext: disable tests with OCaml < 4.08
Date: Mon, 20 Sep 2021 16:19:51 +0000
Message-ID: <138718.patch.4f1a6dfb2404@nixpkgs.nixlore.dev>
In-Reply-To: <138718@nixpkgs.nixlore.dev>
References: <138718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138718/commits/4f1a6dfb240443f3091332c0a7b83a6257cab7f9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/stringext/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/stringext/default.nix b/pkgs/development/ocaml-modules/stringext/default.nix
index 8aaf36baa8b5..3d440cf48959 100644
--- a/pkgs/development/ocaml-modules/stringext/default.nix
+++ b/pkgs/development/ocaml-modules/stringext/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchurl, ocaml, buildDunePackage, ounit, qtest
 # Optionally enable tests; test script use OCaml-4.01+ features
-, doCheck ? lib.versionAtLeast ocaml.version "4.04"
+, doCheck ? lib.versionAtLeast ocaml.version "4.08"
 }:
 
 let version = "1.6.0"; in
