From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/top-level/all-packages.nix
Date: Fri, 23 Apr 2021 14:52:51 +0000
Message-ID: <120346.patch.bb809db7d2d0@nixpkgs.nixlore.dev>
In-Reply-To: <120346@nixpkgs.nixlore.dev>
References: <120346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120346/commits/bb809db7d2d0474052b5402be592bf6219b21f43
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Louis Bettens <lourkeur@users.noreply.github.com>
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ed0583f68f4..67aaa7e84dcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5950,7 +5950,6 @@ in
   lbreakout2 = callPackage ../games/lbreakout2 { };
 
   lefthook = callPackage ../applications/version-management/git-and-tools/lefthook {
-    buildGoModule = buildGoModule;
   };
 
   lego = callPackage ../tools/admin/lego { };
