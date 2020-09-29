From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.namedlist: bitbucket -> gitlab.com
Date: Tue, 29 Sep 2020 18:09:15 +0000
Message-ID: <99109.patch.6e7ca488b77e@nixpkgs.nixlore.dev>
In-Reply-To: <99109@nixpkgs.nixlore.dev>
References: <99109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99109/commits/6e7ca488b77e457a9c4233c29856c48e868180e6
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adapt meta.homepage, as upstream has moved to gitlab.com

(cherry picked from commit 638612dadf64da1f776139b208a0d959142c4adc)
---
 pkgs/development/python-modules/namedlist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/namedlist/default.nix b/pkgs/development/python-modules/namedlist/default.nix
index a180372c18de..874b1e177d27 100644
--- a/pkgs/development/python-modules/namedlist/default.nix
+++ b/pkgs/development/python-modules/namedlist/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Similar to namedtuple, but instances are mutable";
-    homepage = "https://bitbucket.org/ericvsmith/namedlist";
+    homepage = "https://gitlab.com/ericvsmith/namedlist";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ivan ];
   };
