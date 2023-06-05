From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gremlin-console: unpin openjdk
Date: Mon, 05 Jun 2023 10:08:32 +0000
Message-ID: <236063.patch.d49eb4106d9d@nixpkgs.nixlore.dev>
In-Reply-To: <236063@nixpkgs.nixlore.dev>
References: <236063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236063/commits/d49eb4106d9d67f7f71047a8eb807d8fc86d2d55
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1b530a640a1..a53a7be68418 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3536,9 +3536,7 @@ with pkgs;
     SDL = SDL_sixel;
   };
 
-  gremlin-console = callPackage ../applications/misc/gremlin-console {
-    openjdk = openjdk11;
-  };
+  gremlin-console = callPackage ../applications/misc/gremlin-console { };
 
   gremlin-server = callPackage ../applications/misc/gremlin-server {
     openjdk = openjdk11;
