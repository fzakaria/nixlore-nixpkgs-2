From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/46] Fix irmin ocaml constraint
Date: Thu, 24 Mar 2022 17:37:40 +0000
Message-ID: <165661.patch.fbd8b9711b78@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/fbd8b9711b782e19c785067670581880f37e9869
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/irmin/ppx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/irmin/ppx.nix b/pkgs/development/ocaml-modules/irmin/ppx.nix
index ae6cab8138c8..d65c2ca88f24 100644
--- a/pkgs/development/ocaml-modules/irmin/ppx.nix
+++ b/pkgs/development/ocaml-modules/irmin/ppx.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
     sha256 = "sha256-nPtykafZDKDlXs4zBArUHnTK3YxkRuBMM1WLwaGVFRg=";
   };
 
-  minimumOCamlVersion = "4.08";
+  minimumOCamlVersion = "4.10";
 
   strictDeps = true;
 
