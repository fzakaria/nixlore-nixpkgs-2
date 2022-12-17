From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix typos
Date: Sat, 17 Dec 2022 22:02:31 +0000
Message-ID: <206619.patch.8c3b2d503d57@nixpkgs.nixlore.dev>
In-Reply-To: <206619@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619/commits/8c3b2d503d57a56545a96f1b8494eca74fa39327
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index e5f94940332e..fc560793c51a 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -312,7 +312,7 @@ rec {
 
 
   /* Non-overridable form of `callPackageWith'.
-     Applying matching args from `auto' and with `args' to function/file `f'.
+     Applying matching args from `auto' with `args' to function/file `f'.
 
      nix-repl> f = lib.callWith { x = 1; y = 2; z = -1; } ( { x, y }: x + y )
      nix-repl> f { x = 3; }
