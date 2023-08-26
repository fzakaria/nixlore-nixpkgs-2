From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeyple: use python3Packages.gpgme
Date: Sat, 26 Aug 2023 17:56:38 +0000
Message-ID: <251646.patch.c82aaab4ec59@nixpkgs.nixlore.dev>
In-Reply-To: <251646@nixpkgs.nixlore.dev>
References: <251646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251646/commits/c82aaab4ec5978990c84d0b481771dbfe123953a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/zeyple/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/zeyple/default.nix b/pkgs/misc/zeyple/default.nix
index a14996e1d7d16..18c9384537156 100644
--- a/pkgs/misc/zeyple/default.nix
+++ b/pkgs/misc/zeyple/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0r2d1drg2zvwmn3zg0qb32i9mh03r5di9q1yszx23r32rsax9mxh";
   };
 
-  propagatedBuildInputs = [ python3Packages.pygpgme ];
+  propagatedBuildInputs = [ python3Packages.gpgme ];
   installPhase = ''
     install -Dm755 $src/zeyple/zeyple.py $out/bin/zeyple
   '';
