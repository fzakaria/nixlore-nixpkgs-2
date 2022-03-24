From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/ocaml-modules/toml/default.nix
Date: Thu, 24 Mar 2022 19:04:28 +0000
Message-ID: <165676.patch.89ad0a88e78d@nixpkgs.nixlore.dev>
In-Reply-To: <165676@nixpkgs.nixlore.dev>
References: <165676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165676/commits/89ad0a88e78d7520db31543dd293ccad62417084
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/toml/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/toml/default.nix b/pkgs/development/ocaml-modules/toml/default.nix
index 4c7cc76c5939..b79d80016d9c 100644
--- a/pkgs/development/ocaml-modules/toml/default.nix
+++ b/pkgs/development/ocaml-modules/toml/default.nix
@@ -6,8 +6,6 @@ buildDunePackage rec {
   pname = "toml";
   version = "7.0.0";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "ocaml-toml";
     repo = "to.ml";
