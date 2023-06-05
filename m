From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gremlin-server: unpin openjdk
Date: Mon, 05 Jun 2023 10:13:01 +0000
Message-ID: <236064.patch.ba037b2ae066@nixpkgs.nixlore.dev>
In-Reply-To: <236064@nixpkgs.nixlore.dev>
References: <236064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236064/commits/ba037b2ae066ddc7faf73702aa68e8a4629766a1
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1b530a640a1..5c6665da4bbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3540,9 +3540,7 @@ with pkgs;
     openjdk = openjdk11;
   };
 
-  gremlin-server = callPackage ../applications/misc/gremlin-server {
-    openjdk = openjdk11;
-  };
+  gremlin-server = callPackage ../applications/misc/gremlin-server { };
 
   grex = callPackage ../tools/misc/grex {
     inherit (darwin.apple_sdk.frameworks) Security;
