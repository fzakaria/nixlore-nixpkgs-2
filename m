From: "9glenda" <plan9git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eza: add maintainer 9glenda
Date: Wed, 20 Sep 2023 20:03:34 +0000
Message-ID: <256352.patch.1925853d1646@nixpkgs.nixlore.dev>
In-Reply-To: <256352@nixpkgs.nixlore.dev>
References: <256352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256352/commits/1925853d1646945a551d3b3447cc7bf643b4951a
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/eza/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/eza/default.nix b/pkgs/tools/misc/eza/default.nix
index 47c4f40e4ead..c28f7971a86b 100644
--- a/pkgs/tools/misc/eza/default.nix
+++ b/pkgs/tools/misc/eza/default.nix
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/eza-community/eza/releases/tag/v${version}";
     license = licenses.mit;
     mainProgram = "eza";
-    maintainers = with maintainers; [ cafkafk ];
+    maintainers = with maintainers; [ cafkafk _9glenda ];
     platforms = platforms.unix ++ platforms.windows;
   };
 }
