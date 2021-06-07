From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] reason: add superherointj as maintainer
Date: Mon, 07 Jun 2021 13:09:19 +0000
Message-ID: <126066.patch.9de67a62677e@nixpkgs.nixlore.dev>
In-Reply-To: <126066@nixpkgs.nixlore.dev>
References: <126066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126066/commits/9de67a62677e41b166c02fe476ffbb5a4e1fa07e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/reason/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
index 54454d151056..35210aa426e8 100644
--- a/pkgs/development/compilers/reason/default.nix
+++ b/pkgs/development/compilers/reason/default.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     description = "Facebook's friendly syntax to OCaml";
     license = licenses.mit;
     inherit (ocaml.meta) platforms;
-    maintainers = with maintainers; [ volth ];
+    maintainers = with maintainers; [ superherointj volth ];
   };
 }
