From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gremlin-console: use openjdk17
Date: Fri, 25 Nov 2022 20:12:00 +0000
Message-ID: <202903.patch.e19123abd732@nixpkgs.nixlore.dev>
In-Reply-To: <202903@nixpkgs.nixlore.dev>
References: <202903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202903/commits/e19123abd732b98c9ee7d40a05d76ce86a5fee80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02b273a72e09..87f87c088f94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2740,9 +2740,7 @@ with pkgs;
     SDL = SDL_sixel;
   };
 
-  gremlin-console = callPackage ../applications/misc/gremlin-console {
-    openjdk = openjdk11;
-  };
+  gremlin-console = callPackage ../applications/misc/gremlin-console { };
 
   gremlin-server = callPackage ../applications/misc/gremlin-server { };
 
