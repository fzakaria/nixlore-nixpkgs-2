From: "Gytis Ivaskevicius" <gytis02.21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix 'pkgs.callOverlay' docs
Date: Thu, 07 Jul 2022 17:36:45 +0000
Message-ID: <180557.patch.9e7c795c1965@nixpkgs.nixlore.dev>
In-Reply-To: <180557@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557/commits/9e7c795c1965a6bb37137e438851150dded3377f
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/pkgs-lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
index c22d4e07b634..552620d4acbc 100644
--- a/pkgs/pkgs-lib/default.nix
+++ b/pkgs/pkgs-lib/default.nix
@@ -14,7 +14,7 @@
     Type: callOverlay :: (pkgs -> pkgs -> attrs) -> attrs
 
     Example:
-      evalOverlay (final: prev: { a = 42; })
+      callOverlay (final: prev: { a = 42; })
       => { a = 42 }
   */
   callOverlay = overlay:
