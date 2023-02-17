From: =?utf-8?q?Joshua_Niemel=C3=A4?= <josh@jniemela.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] julia_19: add joshniemela to maintainers
Date: Fri, 17 Feb 2023 13:44:51 +0000
Message-ID: <216803.patch.a4f7cd5fe3bc@nixpkgs.nixlore.dev>
In-Reply-To: <216803@nixpkgs.nixlore.dev>
References: <216803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216803/commits/a4f7cd5fe3bc3d961ce0668890295ec542ad00fc
X-GitHub-Login: joshniemela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.9.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/1.9.nix b/pkgs/development/compilers/julia/1.9.nix
index 75c7e5f40406..d13b078494ad 100644
--- a/pkgs/development/compilers/julia/1.9.nix
+++ b/pkgs/development/compilers/julia/1.9.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     description = "High-level performance-oriented dynamical language for technical computing";
     homepage = "https://julialang.org/";
     license = licenses.mit;
-    maintainers = with maintainers; [ nickcao ];
+    maintainers = with maintainers; [ nickcao joshniemela ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 }
