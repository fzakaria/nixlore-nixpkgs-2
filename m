From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/ocaml-modules/uring/default.nix
Date: Sun, 20 Aug 2023 08:39:54 +0000
Message-ID: <250313.patch.152fca45744c@nixpkgs.nixlore.dev>
In-Reply-To: <250313@nixpkgs.nixlore.dev>
References: <250313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250313/commits/152fca45744ce7a9848366379e16bad8484edf45
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uring/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 763ab87ddee9..c44bcf6ec893 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -13,7 +13,6 @@ buildDunePackage rec {
   version = "0.7";
 
   minimalOCamlVersion = "4.12";
-  duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
