From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/networking/twingate/default.nix
Date: Tue, 15 Aug 2023 12:12:26 +0000
Message-ID: <249324.patch.db49b5ca9488@nixpkgs.nixlore.dev>
In-Reply-To: <249324@nixpkgs.nixlore.dev>
References: <249324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249324/commits/db49b5ca9488f1345837aed857d095ccfee72492
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/twingate/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
index 694fd0ba4435..09b3000c875d 100644
--- a/pkgs/applications/networking/twingate/default.nix
+++ b/pkgs/applications/networking/twingate/default.nix
@@ -33,8 +33,6 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
   ];
 
-    unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";
-
   postPatch = ''
     while read file; do
       substituteInPlace "$file" \
