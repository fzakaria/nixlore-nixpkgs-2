From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/gotools/default.nix
Date: Tue, 02 Jun 2020 18:46:34 +0000
Message-ID: <89372.patch.5c3abccfaf9b@nixpkgs.nixlore.dev>
In-Reply-To: <89372@nixpkgs.nixlore.dev>
References: <89372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89372/commits/5c3abccfaf9b28a8a4427dc962a3ed656f5ecc7f
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Roman Volosatovs <rvolosatovs@users.noreply.github.com>
---
 pkgs/development/tools/gotools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
index 7724f5b34fe0..255b664d95e3 100644
--- a/pkgs/development/tools/gotools/default.nix
+++ b/pkgs/development/tools/gotools/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
     sha256 = "0a8c7j4w784w441j3j3bh640vy1g6g214641qv485wyi0xj49anf";
   };
 
-  # The gopls folder has its own module definition which causes a build failure.
+  # The gopls folder contains a Go submodule which causes a build failure.
   # Given that, we can't have the gopls binary be part of the gotools
   # derivation.
   #
