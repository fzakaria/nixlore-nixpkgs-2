From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] eslint_d: add meta.mainProgram
Date: Wed, 16 Aug 2023 19:01:35 +0000
Message-ID: <249597.patch.628a6fb5b9bc@nixpkgs.nixlore.dev>
In-Reply-To: <249597@nixpkgs.nixlore.dev>
References: <249597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249597/commits/628a6fb5b9bc71c62121ea6bfb515ad811bd86b4
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/eslint_d/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/eslint_d/default.nix b/pkgs/development/tools/eslint_d/default.nix
index abaf5857cf79..a49dbfdefc7a 100644
--- a/pkgs/development/tools/eslint_d/default.nix
+++ b/pkgs/development/tools/eslint_d/default.nix
@@ -20,5 +20,6 @@ buildNpmPackage rec {
     homepage = "github.com/mantoni/eslint_d.js";
     license = licenses.mit;
     maintainers = [ maintainers.ehllie ];
+    mainProgram = "eslint_d";
   };
 }
