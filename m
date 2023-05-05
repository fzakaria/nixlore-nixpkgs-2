From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.linol: fix minimalOCamlVersion
Date: Fri, 05 May 2023 09:09:01 +0000
Message-ID: <230070.patch.3576a3e25633@nixpkgs.nixlore.dev>
In-Reply-To: <230070@nixpkgs.nixlore.dev>
References: <230070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230070/commits/3576a3e25633039e9fd4755a2ac6a8c02eda0e3f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/linol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
index 64aace8851b7..34f32cf4f7bf 100644
--- a/pkgs/development/ocaml-modules/linol/default.nix
+++ b/pkgs/development/ocaml-modules/linol/default.nix
@@ -5,7 +5,7 @@ rec {
   pname = "linol";
   version = "2023-04-25";
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.14";
   duneVersion = "3";
 
   src = fetchFromGitHub {
