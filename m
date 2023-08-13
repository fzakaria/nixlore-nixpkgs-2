From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xclip: remove duplicate meta.mainProgram
Date: Sun, 13 Aug 2023 07:08:01 +0000
Message-ID: <248852.patch.5b46c671ce9a@nixpkgs.nixlore.dev>
In-Reply-To: <248852@nixpkgs.nixlore.dev>
References: <248852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248852/commits/5b46c671ce9a1d72d1ae1b20b98525a654d56a5d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial revert of https://github.com/NixOS/nixpkgs/pull/248624
---
 pkgs/tools/misc/xclip/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/xclip/default.nix b/pkgs/tools/misc/xclip/default.nix
index 2607cbf85612..721d300a19ed 100644
--- a/pkgs/tools/misc/xclip/default.nix
+++ b/pkgs/tools/misc/xclip/default.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation rec {
     description = "Tool to access the X clipboard from a console application";
     homepage = "https://github.com/astrand/xclip";
     license = lib.licenses.gpl2;
-    mainProgram = "xclip";
     platforms = lib.platforms.all;
     mainProgram = "xclip";
   };
