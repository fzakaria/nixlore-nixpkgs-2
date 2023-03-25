From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.csexp: add changelog to meta
Date: Sat, 25 Mar 2023 15:23:48 +0000
Message-ID: <223084.patch.3a4ba9e8ea7e@nixpkgs.nixlore.dev>
In-Reply-To: <223084@nixpkgs.nixlore.dev>
References: <223084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223084/commits/3a4ba9e8ea7eb26e68adae559aadb13f76d7ad77
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csexp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
index 4b0df7e1f31c..4f72a3c09544 100644
--- a/pkgs/development/ocaml-modules/csexp/default.nix
+++ b/pkgs/development/ocaml-modules/csexp/default.nix
@@ -12,8 +12,9 @@ buildDunePackage rec {
   minimalOCamlVersion = "4.03";
 
   meta = with lib; {
-    homepage = "https://github.com/ocaml-dune/csexp/";
     description = "Minimal support for Canonical S-expressions";
+    homepage = "https://github.com/ocaml-dune/csexp";
+    changelog = "https://github.com/ocaml-dune/csexp/raw/${version}/CHANGES.md";
     license = licenses.mit;
     maintainers = with maintainers; [ marsam ];
   };
