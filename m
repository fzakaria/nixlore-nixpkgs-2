From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pv: Add myself as maintainer
Date: Wed, 16 Aug 2023 18:58:03 +0000
Message-ID: <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
In-Reply-To: <249594@nixpkgs.nixlore.dev>
References: <249594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249594/commits/6e94d939928536f95f3baf4efff0189acd7f6e62
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/misc/pv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pv/default.nix b/pkgs/tools/misc/pv/default.nix
index e9af23e91e9f..236137ff7937 100644
--- a/pkgs/tools/misc/pv/default.nix
+++ b/pkgs/tools/misc/pv/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.ivarch.com/programs/pv.shtml";
     description = "Tool for monitoring the progress of data through a pipeline";
     license = lib.licenses.artistic2;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
     platforms = lib.platforms.all;
   };
 }
