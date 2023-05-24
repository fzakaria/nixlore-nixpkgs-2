From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.polynomial: disable for OCaml < 4.08
Date: Wed, 24 May 2023 08:39:23 +0000
Message-ID: <233773.patch.8a2ccaac6b8b@nixpkgs.nixlore.dev>
In-Reply-To: <233773@nixpkgs.nixlore.dev>
References: <233773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233773/commits/8a2ccaac6b8ba64675b85ac1c51d0e40609af650
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d9fe9971d4a71712c1a154b1dc14ff315fb9bf2)
---
 pkgs/development/ocaml-modules/polynomial/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/polynomial/default.nix b/pkgs/development/ocaml-modules/polynomial/default.nix
index e23ae5f25fae..cd56175d72d9 100644
--- a/pkgs/development/ocaml-modules/polynomial/default.nix
+++ b/pkgs/development/ocaml-modules/polynomial/default.nix
@@ -9,6 +9,7 @@ buildDunePackage rec {
   pname = "polynomial";
   version = "0.4.0";
   duneVersion = "3";
+  minimalOCamlVersion = "4.08";
   src = fetchFromGitLab {
     owner = "nomadic-labs";
     repo = "cryptography/ocaml-polynomial";
