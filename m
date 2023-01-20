From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Testing backports for moved files
Date: Fri, 20 Jan 2023 21:44:50 +0000
Message-ID: <211832.patch.60f90847d9cb@nixpkgs.nixlore.dev>
In-Reply-To: <211832@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832/commits/60f90847d9cbf41fc7b10c85cc030a62ba636efe
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/unit/he/heisenbridge/pkg-fun.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/unit/he/heisenbridge/pkg-fun.nix b/pkgs/unit/he/heisenbridge/pkg-fun.nix
index db7d40ad35d5..2535cfc9a8fc 100644
--- a/pkgs/unit/he/heisenbridge/pkg-fun.nix
+++ b/pkgs/unit/he/heisenbridge/pkg-fun.nix
@@ -15,7 +15,7 @@ let
   };
 
 in python.pkgs.buildPythonApplication rec {
-  pname = "heisenbridge";
+  pname = "eisenbridge";
   version = "1.13.1";
 
   src = fetchFromGitHub {
