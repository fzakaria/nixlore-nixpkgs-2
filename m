From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update default.nix
Date: Thu, 11 May 2023 16:09:32 +0000
Message-ID: <231313.patch.f1e9e92cfd49@nixpkgs.nixlore.dev>
In-Reply-To: <231313@nixpkgs.nixlore.dev>
References: <231313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231313/commits/f1e9e92cfd495d6ba1906cabd0f324940f9c7781
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/beekeeper-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
index 9893afde2d88..d97568448a23 100644
--- a/pkgs/development/tools/database/beekeeper-studio/default.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/default.nix
@@ -3,4 +3,4 @@
 let
   builder = if ultimate then ./ultimate-edition.nix
                         else ./community-edition.nix;
-in callPackage builder {}
\ No newline at end of file
+in callPackage builder {}
