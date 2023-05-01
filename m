From: "Antonio Nuno Monteiro" <anmonteiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Mon, 01 May 2023 07:24:25 +0000
Message-ID: <229239.patch.4c598381e0b7@nixpkgs.nixlore.dev>
In-Reply-To: <229239@nixpkgs.nixlore.dev>
References: <229239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229239/commits/4c598381e0b742608d481ae4bf88ac31f69df978
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/postgresql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
index b27ea67eb283..4140baa675cb 100644
--- a/pkgs/development/ocaml-modules/postgresql/default.nix
+++ b/pkgs/development/ocaml-modules/postgresql/default.nix
@@ -18,7 +18,7 @@ buildDunePackage rec {
   nativeBuildInputs = [ postgresql ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ postgresql ];
-  
+
   meta = {
     description = "Bindings to the PostgreSQL library";
     license = lib.licenses.lgpl21Plus;
