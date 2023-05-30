From: "hugosenari" <hugosenari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib.simple-options: fix type in default
Date: Tue, 30 May 2023 11:37:07 +0000
Message-ID: <234990.patch.20f476e5a2cf@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990/commits/20f476e5a2cf32de996fa84f8d8234b13b6ebe86
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index ce49f1dec089..3485edad0d4a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -32,7 +32,7 @@ let
     # module system
     modules = callLibs ./modules.nix;
     options = callLibs ./options.nix;
-    simple-options = callLibs ./simple-options.nix;
+    simpleOptions = callLibs ./simple-options.nix;
     types = callLibs ./types.nix;
 
     # constants
