From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ocamlPackages.alcotest-mirage: use Dune 3
Date: Fri, 10 Mar 2023 19:54:13 +0000
Message-ID: <220543.patch.8122f3ef0db4@nixpkgs.nixlore.dev>
In-Reply-To: <220543@nixpkgs.nixlore.dev>
References: <220543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220543/commits/8122f3ef0db47dee5efe38af152a1b1c5c56ff5a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/alcotest/mirage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/alcotest/mirage.nix b/pkgs/development/ocaml-modules/alcotest/mirage.nix
index dcf6533cdab1..e27889b40462 100644
--- a/pkgs/development/ocaml-modules/alcotest/mirage.nix
+++ b/pkgs/development/ocaml-modules/alcotest/mirage.nix
@@ -5,6 +5,8 @@ buildDunePackage {
 
   inherit (alcotest) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ alcotest lwt logs mirage-clock duration ];
 
   doCheck = true;
