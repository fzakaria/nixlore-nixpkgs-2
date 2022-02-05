From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tendermint: Update to go 1.17
Date: Sat, 05 Feb 2022 06:32:47 +0000
Message-ID: <158204.patch.024b7234f699@nixpkgs.nixlore.dev>
In-Reply-To: <158204@nixpkgs.nixlore.dev>
References: <158204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158204/commits/024b7234f699c39f176be291cbe59bc0e903fc07
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built cleanly - hash regenerated, but no change
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05307f1e9461..d352d350d174 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29253,9 +29253,7 @@ with pkgs;
 
   tenacity = callPackage ../applications/audio/tenacity { wxGTK = wxGTK31-gtk3; };
 
-  tendermint = callPackage ../tools/networking/tendermint {
-    buildGoModule = buildGo116Module;
-  };
+  tendermint = callPackage ../tools/networking/tendermint { };
 
   termdbms = callPackage ../development/tools/database/termdbms { };
 
