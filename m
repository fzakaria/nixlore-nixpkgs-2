From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.torch:_0.14_=E2=86=92_0.15?=
Date: Fri, 14 Oct 2022 07:31:22 +0000
Message-ID: <195929.patch.f95f4b7ced19@nixpkgs.nixlore.dev>
In-Reply-To: <195929@nixpkgs.nixlore.dev>
References: <195929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195929/commits/f95f4b7ced19bbbac20c532ac589a9f95acbe10e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/torch/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/torch/default.nix b/pkgs/development/ocaml-modules/torch/default.nix
index fd7036ac6c89..dddbf8a790d5 100644
--- a/pkgs/development/ocaml-modules/torch/default.nix
+++ b/pkgs/development/ocaml-modules/torch/default.nix
@@ -17,9 +17,7 @@
 
 buildDunePackage rec {
   pname = "torch";
-  version = "0.14";
-
-  useDune2 = true;
+  version = "0.15";
 
   minimalOCamlVersion = "4.08";
 
@@ -27,7 +25,7 @@ buildDunePackage rec {
     owner = "LaurentMazare";
     repo   = "ocaml-${pname}";
     rev    = version;
-    sha256 = "sha256:039anfvzsalbqi5cdp95bbixcwr2ngharihgd149hcr0wa47y700";
+    sha256 = "sha256-EXJqlAGa0LwQKY8IlmcoJs0l2eRTiUhuzMHfakrslXU=";
   };
 
   buildInputs = [ dune-configurator ];
@@ -56,6 +54,5 @@ buildDunePackage rec {
     description = "Ocaml bindings to Pytorch";
     maintainers = [ maintainers.bcdarwin ];
     license = licenses.asl20;
-    broken = lib.versionAtLeast torch.version "1.11";
   };
 }
