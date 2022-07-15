From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Fri, 15 Jul 2022 00:48:27 +0000
Message-ID: <181546.patch.f3fabc850f33@nixpkgs.nixlore.dev>
In-Reply-To: <181546@nixpkgs.nixlore.dev>
References: <181546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181546/commits/f3fabc850f333169176c9f1bc05851bbf1acb204
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/stellarsolver/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix b/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
index b0519b158b1b..9236ac55eb65 100644
--- a/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
+++ b/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
@@ -9,7 +9,7 @@ mkDerivation rec {
     owner = "rlancaste";
     repo = pname;
     rev = version;
-    sha256 = "sha256-1g5rs9bzbadbm6ss0c4b0491jqha7yifpfd48y0ilfl5mwwp6x62=";
+    sha256 = "sha256-DSydgn9brVQlVNfW8Lnw/ZNs7aftokkCuJshgqmegpY=";
   };
 
   nativeBuildInputs = [ cmake ];
