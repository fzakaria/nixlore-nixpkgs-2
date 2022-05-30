From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.celery: unmark as broken
Date: Mon, 30 May 2022 23:46:20 +0000
Message-ID: <175542.patch.0ec5b05673ac@nixpkgs.nixlore.dev>
In-Reply-To: <175542@nixpkgs.nixlore.dev>
References: <175542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175542/commits/0ec5b05673ac3b8bcaf324c1737def0c3de7ca36
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mistakenly marked broken due to a spurious hydra failure

(cherry picked from commit 67dffc3000fb931058e39a2967a4d66d3cc05af4)
---
 pkgs/development/python-modules/celery/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 95825187b07b..77f7aa495e4b 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -90,7 +90,6 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Distributed task queue";
     homepage = "https://github.com/celery/celery/";
     license = licenses.bsd3;
