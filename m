From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remove unnecessary `with lib;`
Date: Fri, 09 Sep 2022 09:45:12 +0000
Message-ID: <190467.patch.d4fd52acde1e@nixpkgs.nixlore.dev>
In-Reply-To: <190467@nixpkgs.nixlore.dev>
References: <190467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190467/commits/d4fd52acde1e840c9cce69eb4365fa1bbe89843e
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/octosql/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
index efcd25186950..8a31ab58fa8c 100644
--- a/pkgs/tools/misc/octosql/default.nix
+++ b/pkgs/tools/misc/octosql/default.nix
@@ -3,8 +3,6 @@
 , fetchFromGitHub
 }:
 
-with lib;
-
 buildGoModule rec {
   pname = "octosql";
   version = "0.9.3";
