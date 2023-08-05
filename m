From: "Keenan Weaver" <37268985+keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doomrunner: 1.8.0 -> 1.8.1
Date: Sat, 05 Aug 2023 20:48:00 +0000
Message-ID: <247394.patch.d7768d14f6d3@nixpkgs.nixlore.dev>
In-Reply-To: <247394@nixpkgs.nixlore.dev>
References: <247394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247394/commits/d7768d14f6d37d62603e4a38e88c61cd7a5f38f6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/doomrunner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/doom-ports/doomrunner/default.nix b/pkgs/games/doom-ports/doomrunner/default.nix
index fc715145332d..3c1e574ca5b1 100644
--- a/pkgs/games/doom-ports/doomrunner/default.nix
+++ b/pkgs/games/doom-ports/doomrunner/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doomrunner";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "Youda008";
     repo = "DoomRunner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-twiykuUhp4+TMgUhezgelldJBbtlqA32Ah3DalFsvPo=";
+    hash = "sha256-mUtUXDcQXs5zTh9Msb3dXFicIsfbZpE9M8OPqtajDhw=";
   };
 
   buildInputs = [ qtbase ];
