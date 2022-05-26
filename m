From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pyprecice: remove whitespaces
Date: Thu, 26 May 2022 13:06:28 +0000
Message-ID: <174728.patch.03128a1f486e@nixpkgs.nixlore.dev>
In-Reply-To: <174728@nixpkgs.nixlore.dev>
References: <174728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174728/commits/03128a1f486eac4d9315622bb8228684c3ed4c04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprecice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
index 4a78da435256..621850742af2 100644
--- a/pkgs/development/python-modules/pyprecice/default.nix
+++ b/pkgs/development/python-modules/pyprecice/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   # Disable Test because everything depends on open mpi which requires network
   doCheck = false;
-  
+
   # Do not use pythonImportsCheck because this will also initialize mpi which requires a network interface
 
   meta = with lib; {
