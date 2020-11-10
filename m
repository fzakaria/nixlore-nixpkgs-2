From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/top-level/all-packages.nix
Date: Tue, 10 Nov 2020 22:28:57 +0000
Message-ID: <103355.patch.5544e4248cb2@nixpkgs.nixlore.dev>
In-Reply-To: <103355@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355/commits/5544e4248cb20eee3f2d390e10c846a531e43bf3
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e50c24bf0485..53435bfcc662 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -688,7 +688,7 @@ in
     inherit (darwin.apple_sdk.frameworks) Carbon Cocoa Kernel;
   };
 
-  Archi = callPackage ../tools/misc/Archi { };
+  archi = callPackage ../tools/misc/archi { };
 
   cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
 
