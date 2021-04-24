From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/top-level/all-packages.nix
Date: Sat, 24 Apr 2021 12:27:35 +0000
Message-ID: <120521.patch.5016f61b8910@nixpkgs.nixlore.dev>
In-Reply-To: <120521@nixpkgs.nixlore.dev>
References: <120521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120521/commits/5016f61b8910eba755f1fe3108d4490274ce476d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc0e43beeec0..c431719e409c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30915,7 +30915,7 @@ in
 
   fac-build = callPackage ../development/tools/build-managers/fac {};
 
-  treefmt = callPackage ../development/tools/treefmt {};
+  treefmt = callPackage ../development/tools/treefmt { };
 
   bottom = callPackage ../tools/system/bottom {};
 
