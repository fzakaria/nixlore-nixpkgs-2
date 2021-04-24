From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/treefmt/default.nix
Date: Sat, 24 Apr 2021 12:27:36 +0000
Message-ID: <120521.patch.27e8a477c20e@nixpkgs.nixlore.dev>
In-Reply-To: <120521@nixpkgs.nixlore.dev>
References: <120521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120521/commits/27e8a477c20e3671ba251e870a332fc17c1a4ce4
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/treefmt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/treefmt/default.nix b/pkgs/development/tools/treefmt/default.nix
index ab141f663e0c..c90492c6aeca 100644
--- a/pkgs/development/tools/treefmt/default.nix
+++ b/pkgs/development/tools/treefmt/default.nix
@@ -17,6 +17,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/numtide/treefmt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ zimbatm ];
-    platforms = lib.platforms.unix;
   };
 }
