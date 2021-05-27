From: "Rudi Grinberg" <me@rgrinberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add ocamlformat_18_0 as a toplevel alias
Date: Thu, 27 May 2021 06:58:53 +0000
Message-ID: <124573.patch.db9740579e85@nixpkgs.nixlore.dev>
In-Reply-To: <124573@nixpkgs.nixlore.dev>
References: <124573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124573/commits/db9740579e852ddf76888dfe748292c92868262e
X-GitHub-Login: rgrinberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consistent with all other ocamlformat versions

Signed-off-by: Rudi Grinberg <me@rgrinberg.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16496656714f..23bd1620b399 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11533,7 +11533,7 @@ in
     ocamlformat # latest version
     ocamlformat_0_11_0 ocamlformat_0_12 ocamlformat_0_13_0 ocamlformat_0_14_0
     ocamlformat_0_14_1 ocamlformat_0_14_2 ocamlformat_0_14_3 ocamlformat_0_15_0
-    ocamlformat_0_15_1 ocamlformat_0_16_0 ocamlformat_0_17_0;
+    ocamlformat_0_15_1 ocamlformat_0_16_0 ocamlformat_0_17_0 ocamlformat_0_18_0;
 
   orc = callPackage ../development/compilers/orc { };
 
