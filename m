From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/pycddl/default.nix
Date: Tue, 14 Mar 2023 21:14:10 +0000
Message-ID: <221220.patch.9a8b829a8944@nixpkgs.nixlore.dev>
In-Reply-To: <221220@nixpkgs.nixlore.dev>
References: <221220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221220/commits/9a8b829a89449eeb634ec49d8b5d58600524ba56
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pycddl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
index 528e6689e311..389717400670 100644
--- a/pkgs/development/python-modules/pycddl/default.nix
+++ b/pkgs/development/python-modules/pycddl/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     # benchmarks too, otherwise they fail at import time due to the missing
     # dependency.
     rm tests/test_benchmarks.py
-    '';
+  '';
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
