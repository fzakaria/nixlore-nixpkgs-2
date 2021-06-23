From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/python-modules/pyscf/default.nix
Date: Wed, 23 Jun 2021 10:27:10 +0000
Message-ID: <127880.patch.02c2cfc53e9a@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880/commits/02c2cfc53e9a8a68218e238066394b8f259b1d59
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index ca903df3656b..0af38e3f8bea 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -1,6 +1,6 @@
 { buildPythonPackage, lib, fetchFromGitHub, libcint, libxc, xcfun, blas
 , numpy, scipy, h5py
-} :
+}:
 
 buildPythonPackage rec {
   pname = "pyscf";
