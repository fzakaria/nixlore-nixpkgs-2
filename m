From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2mod_cli: 1.0.6 -> 1.0.7
Date: Sun, 11 Apr 2021 14:35:58 +0000
Message-ID: <119145.patch.a8c517aa0fb4@nixpkgs.nixlore.dev>
In-Reply-To: <119145@nixpkgs.nixlore.dev>
References: <119145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119145/commits/a8c517aa0fb45bc2ed6c710e12e1f8b0b7e86e42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/r2mod_cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/r2mod_cli/default.nix b/pkgs/games/r2mod_cli/default.nix
index f45dd3948626..bd04cd951b1e 100644
--- a/pkgs/games/r2mod_cli/default.nix
+++ b/pkgs/games/r2mod_cli/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "r2mod_cli";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "Foldex";
     repo = "r2mod_cli";
     rev = "v${version}";
-    sha256 = "0as3nl9qiyf9daf2n78lyish319qclf2gbhr20mdd5wnqmxpk276";
+    sha256 = "sha256-iCA8/LrNM15xDci2yrgia0iQWOoDAU9MthCtp1/ywo4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
