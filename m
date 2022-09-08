From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] coqPackages.gaia-hydras: enable for Coq 8.16
Date: Thu, 08 Sep 2022 16:11:11 +0000
Message-ID: <190356.patch.bdc09cc2e13b@nixpkgs.nixlore.dev>
In-Reply-To: <190356@nixpkgs.nixlore.dev>
References: <190356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190356/commits/bdc09cc2e13b256075f67d83b03f75282050f412
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/gaia-hydras/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/gaia-hydras/default.nix b/pkgs/development/coq-modules/gaia-hydras/default.nix
index d4bcaa8ef81f..ce254aff78bb 100644
--- a/pkgs/development/coq-modules/gaia-hydras/default.nix
+++ b/pkgs/development/coq-modules/gaia-hydras/default.nix
@@ -11,7 +11,7 @@ with lib; mkCoqDerivation rec {
 
   inherit version;
   defaultVersion = with versions; switch [coq.coq-version mathcomp.version] [
-    { cases = [ (range "8.14" "8.15") (isGe "1.12.0") ]; out = "0.6"; }
+    { cases = [ (range "8.14" "8.16") (isGe "1.12.0") ]; out = "0.6"; }
     { cases = [ (range "8.13" "8.14") (isGe "1.12.0") ]; out = "0.5"; }
   ] null;
 
