From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/tdom/default.nix
Date: Fri, 26 May 2023 07:35:12 +0000
Message-ID: <234163.patch.beebc340b3b2@nixpkgs.nixlore.dev>
In-Reply-To: <234163@nixpkgs.nixlore.dev>
References: <234163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234163/commits/beebc340b3b28d451d382e61966d6f9064d294d7
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/development/libraries/tdom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tdom/default.nix b/pkgs/development/libraries/tdom/default.nix
index 92934f1b6a72..18f1b74e66ef 100644
--- a/pkgs/development/libraries/tdom/default.nix
+++ b/pkgs/development/libraries/tdom/default.nix
@@ -7,7 +7,7 @@ tcl.mkTclDerivation {
   src = fetchfossil {
     url = "http://tdom.org";
     rev = "3eb60c75dad1df56";
-    sha256 = "sha256-3Odqzlo9wEpbSQceHNaeceb6OSWtueSxyWxmfc7T1AY=";
+    hash = "sha256-3Odqzlo9wEpbSQceHNaeceb6OSWtueSxyWxmfc7T1AY=";
   };
 
   meta = with lib; {
