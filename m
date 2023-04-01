From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammaray: pname should be lower case
Date: Sat, 01 Apr 2023 19:20:46 +0000
Message-ID: <224265.patch.0a27cac9b182@nixpkgs.nixlore.dev>
In-Reply-To: <224265@nixpkgs.nixlore.dev>
References: <224265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224265/commits/0a27cac9b182f9ea3a50d1aa70107759fcdb672c
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gammaray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gammaray/default.nix b/pkgs/development/tools/gammaray/default.nix
index 22c4872f52c4..aa334bfd2e42 100644
--- a/pkgs/development/tools/gammaray/default.nix
+++ b/pkgs/development/tools/gammaray/default.nix
@@ -10,7 +10,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "GammaRay";
+  pname = "gammaray";
   version = "2.11.3";
 
   src = fetchFromGitHub {
