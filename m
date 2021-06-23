From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-louvain: reenable tests
Date: Wed, 23 Jun 2021 15:16:00 +0000
Message-ID: <127926.patch.db2ce99e1c7d@nixpkgs.nixlore.dev>
In-Reply-To: <127926@nixpkgs.nixlore.dev>
References: <127926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127926/commits/db2ce99e1c7d8fe0bb38bb07a468c4843e14fbed
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-louvain/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-louvain/default.nix b/pkgs/development/python-modules/python-louvain/default.nix
index 56511230fa2f..6d22c1fd845a 100644
--- a/pkgs/development/python-modules/python-louvain/default.nix
+++ b/pkgs/development/python-modules/python-louvain/default.nix
@@ -15,9 +15,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ networkx numpy ];
 
-  # no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "community" ];
 
   meta = with lib; {
