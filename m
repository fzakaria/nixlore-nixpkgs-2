From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pyscf: disable tests
Date: Wed, 23 Jun 2021 10:27:09 +0000
Message-ID: <127880.patch.21f7b183320a@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880/commits/21f7b183320a3dd8ad4816b91c2cdfa61a5fe386
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 0888c63fca0c..ca903df3656b 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -28,9 +28,8 @@ buildPythonPackage rec {
 
   PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
 
-  doCheck = true;
+  doCheck = false;
   pythonImportsCheck = [ "pyscf" ];
-  checkInputs = [ ];
 
   meta = with lib; {
     description = "Python-based simulations of chemistry framework";
