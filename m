From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maim: set meta.mainProgram
Date: Sat, 02 Sep 2023 06:10:55 +0000
Message-ID: <252884.patch.83922839dcd3@nixpkgs.nixlore.dev>
In-Reply-To: <252884@nixpkgs.nixlore.dev>
References: <252884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252884/commits/83922839dcd32494d334d035ec65ccab00a43ce2
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/maim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/maim/default.nix b/pkgs/tools/graphics/maim/default.nix
index f4851c6bcabf8..ce91e361a6eb1 100644
--- a/pkgs/tools/graphics/maim/default.nix
+++ b/pkgs/tools/graphics/maim/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
   doCheck = false;
 
   meta = with lib; {
+    mainProgram = "maim";
     inherit (src.meta) homepage;
     description = "A command-line screenshot utility";
     longDescription = ''
