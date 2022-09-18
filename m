From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_18-bin: add nickcao as a maintainer
Date: Sun, 18 Sep 2022 13:46:52 +0000
Message-ID: <191800.patch.d35fab6ce244@nixpkgs.nixlore.dev>
In-Reply-To: <191800@nixpkgs.nixlore.dev>
References: <191800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191800/commits/d35fab6ce244858bf6e8156395c64236d9c5d938
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.8-bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/1.8-bin.nix b/pkgs/development/compilers/julia/1.8-bin.nix
index 9b57697bbed9..67241bbdcfe0 100644
--- a/pkgs/development/compilers/julia/1.8-bin.nix
+++ b/pkgs/development/compilers/julia/1.8-bin.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     homepage = "https://julialang.org";
     # Bundled and linked with various GPL code, although Julia itself is MIT.
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ninjin raskin ];
+    maintainers = with lib.maintainers; [ ninjin raskin nickcao ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
     mainProgram = "julia";
   };
