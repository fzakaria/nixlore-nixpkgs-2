From: "Sven Over" <sven@cord.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spr: add maintainers
Date: Wed, 29 Mar 2023 12:38:26 +0000
Message-ID: <223744.patch.ddd009e417e6@nixpkgs.nixlore.dev>
In-Reply-To: <223744@nixpkgs.nixlore.dev>
References: <223744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223744/commits/ddd009e417e6d72479d79e472e36baec833e32ca
X-GitHub-Login: sven-of-cord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I am leaving my current job, I am adding my private GitHub account to the list of maintainers (@spacedentist), as well as two of my coworkers.
---
 pkgs/development/tools/spr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/spr/default.nix b/pkgs/development/tools/spr/default.nix
index a9ed5c3c2128..8367c9a94ca9 100644
--- a/pkgs/development/tools/spr/default.nix
+++ b/pkgs/development/tools/spr/default.nix
@@ -22,6 +22,6 @@ rustPlatform.buildRustPackage rec {
     description = "Submit pull requests for individual, amendable, rebaseable commits to GitHub";
     homepage = "https://github.com/getcord/spr";
     license = licenses.mit;
-    maintainers = with maintainers; [ sven-of-cord ];
+    maintainers = with maintainers; [ sven-of-cord spacedentist jozef-mokry flooey ];
   };
 }
