From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.lambdapi: fix hash
Date: Mon, 13 Mar 2023 13:20:39 +0000
Message-ID: <220986.patch.eb5dd9c7b682@nixpkgs.nixlore.dev>
In-Reply-To: <220986@nixpkgs.nixlore.dev>
References: <220986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220986/commits/eb5dd9c7b6823916dab2021a4395309751ae087b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lambdapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/lambdapi/default.nix b/pkgs/development/ocaml-modules/lambdapi/default.nix
index 8f7b1e2f6199..ddb428f720ee 100644
--- a/pkgs/development/ocaml-modules/lambdapi/default.nix
+++ b/pkgs/development/ocaml-modules/lambdapi/default.nix
@@ -24,7 +24,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/Deducteam/lambdapi/releases/download/${version}/lambdapi-${version}.tbz";
-    hash = "sha256-xWnKJtfTaLBNxpq4+LNLvVyqLg5wP7yD4FTvm0853XU=";
+    hash = "sha256-7ww2TjVcbEQyfmLnnEhLGAjW4US9a4mdOfDJw6NR1fI=";
   };
 
   nativeBuildInputs = [ menhir ];
