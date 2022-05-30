From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.celery: unmark as broken
Date: Mon, 30 May 2022 21:45:52 +0000
Message-ID: <175528.patch.67dffc3000fb@nixpkgs.nixlore.dev>
In-Reply-To: <175528@nixpkgs.nixlore.dev>
References: <175528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175528/commits/67dffc3000fb931058e39a2967a4d66d3cc05af4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mistakenly marked broken due to a spurious hydra failure
---
 pkgs/development/python-modules/celery/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 50a4e4661caa..1a04fce11dc3 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -85,7 +85,6 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Distributed task queue";
     homepage = "https://github.com/celery/celery/";
     license = licenses.bsd3;
