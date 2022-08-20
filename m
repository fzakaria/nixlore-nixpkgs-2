From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/development/ocaml-modules/ocaml-vdom/default.nix
Date: Sat, 20 Aug 2022 17:45:18 +0000
Message-ID: <187622.patch.a09fbf76a4c4@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622/commits/a09fbf76a4c4c2f7290c1f41ffe567cf9f8c017e
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/ocaml-vdom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
index ef54c570b9d2..4d4053135107 100644
--- a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
@@ -3,7 +3,7 @@
 buildDunePackage rec {
   pname = "ocaml-vdom";
   version = "0.2";
-  minimumOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.08";
   duneVersion = "3";
 
   src = fetchurl {
