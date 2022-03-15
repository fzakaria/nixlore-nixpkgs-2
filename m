From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/development/python-modules/pandoc-xnos/default.nix
Date: Tue, 15 Mar 2022 22:51:05 +0000
Message-ID: <164328.patch.77e956ef7685@nixpkgs.nixlore.dev>
In-Reply-To: <164328@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328/commits/77e956ef7685ed489bcb1e775065af7610e4354d
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pandoc-xnos/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandoc-xnos/default.nix b/pkgs/development/python-modules/pandoc-xnos/default.nix
index 28044d4bc240..ce365708b35d 100644
--- a/pkgs/development/python-modules/pandoc-xnos/default.nix
+++ b/pkgs/development/python-modules/pandoc-xnos/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pandocfilters psutil ];
 
-  doCheck = true;
-
   pythonImportsCheck = [ "pandocxnos" ];
 
   meta = with lib; {
