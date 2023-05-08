From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: fix typo in aliases
Date: Mon, 08 May 2023 12:58:39 +0000
Message-ID: <230676.patch.a01513b8ac0e@nixpkgs.nixlore.dev>
In-Reply-To: <230676@nixpkgs.nixlore.dev>
References: <230676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230676/commits/a01513b8ac0e7956e7d7bed3c82e05418421676e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index afd2da32b6e1..697dd812f7ed 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -39,5 +39,5 @@ mapAliases {
   "@google/clasp" = pkgs.google-clasp; # Added 2023-05-07
   "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
   manta = pkgs.node-manta; # Added 2023-05-06
-  trito = pkgs.triton; # Added 2023-05-06
+  triton = pkgs.triton; # Added 2023-05-06
 }
