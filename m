From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml-lsp: 1.4.1 -> 1.5.0
Date: Fri, 19 Mar 2021 01:00:49 +0000
Message-ID: <116810.patch.660c430d1b66@nixpkgs.nixlore.dev>
In-Reply-To: <116810@nixpkgs.nixlore.dev>
References: <116810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116810/commits/660c430d1b66d14edb3a4a08e282c2dcd5906de4
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocaml/ocaml-lsp/releases/tag/1.5.0
---
 pkgs/development/ocaml-modules/ocaml-lsp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
index 46c84d8d70d2..1c38e1d84c40 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
@@ -14,10 +14,10 @@
 , lib
 }:
 let
-  version = "1.4.1";
+  version = "1.5.0";
   src = fetchzip {
     url = "https://github.com/ocaml/ocaml-lsp/releases/download/${version}/jsonrpc-${version}.tbz";
-    sha256 = "0hzpw17qfhb0cxgwah1fv4k300r363dy1kv0977anl44dlanx1v5";
+    sha256 = "0njjn0b2nmmdn243bddp5fxvrv3c9555dviha3ynd55jap8z8dr7";
   };
 
   # unvendor some (not all) dependencies.
