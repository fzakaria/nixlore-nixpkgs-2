From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fzf-make: add sigmanificient as a maintainer
Date: Fri, 18 Aug 2023 19:19:38 +0000
Message-ID: <250014.patch.2cdd202f98f5@nixpkgs.nixlore.dev>
In-Reply-To: <250014@nixpkgs.nixlore.dev>
References: <250014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250014/commits/2cdd202f98f5df7b641e721a9af9dbcfb780af62
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Sigmanificient <edhyjox@gmail.com>
---
 pkgs/development/tools/misc/fzf-make/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/fzf-make/default.nix b/pkgs/development/tools/misc/fzf-make/default.nix
index 0da19768534c..23017c0afaa3 100644
--- a/pkgs/development/tools/misc/fzf-make/default.nix
+++ b/pkgs/development/tools/misc/fzf-make/default.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/kyu08/fzf-make";
     changelog = "https://github.com/kyu08/fzf-make/releases/tag/${src.rev}";
     license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with maintainers; [ figsoda sigmanificient ];
     mainProgram = "fzf-make";
   };
 }
