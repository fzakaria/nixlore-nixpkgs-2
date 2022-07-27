From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skim: set meta.mainProgram
Date: Wed, 27 Jul 2022 22:06:55 +0000
Message-ID: <183159.patch.5b27851cdb65@nixpkgs.nixlore.dev>
In-Reply-To: <183159@nixpkgs.nixlore.dev>
References: <183159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183159/commits/5b27851cdb6576f37f8c16a7aafe2f4fc4b85ebc
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/skim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/skim/default.nix b/pkgs/tools/misc/skim/default.nix
index e7a39709630e..80947ee06ae1 100644
--- a/pkgs/tools/misc/skim/default.nix
+++ b/pkgs/tools/misc/skim/default.nix
@@ -39,6 +39,7 @@ rustPlatform.buildRustPackage rec {
     description = "Command-line fuzzy finder written in Rust";
     homepage = "https://github.com/lotabout/skim";
     license = licenses.mit;
+    mainProgram = "sk";
     maintainers = with maintainers; [ dywedir ];
   };
 }
