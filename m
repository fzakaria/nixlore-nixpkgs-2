From: "Dennis" <52411861+DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/46] Update default.nix
Date: Sat, 15 Jul 2023 22:19:12 +0000
Message-ID: <243735.patch.55b50532de5a@nixpkgs.nixlore.dev>
In-Reply-To: <243735@nixpkgs.nixlore.dev>
References: <243735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243735/commits/55b50532de5a4c8ded69cb5c6a0878ba2daa11ee
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitsandbytes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index d63b79a1e20b..073e5d14b153 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -5,7 +5,7 @@
 , pythonOlder
 , pytestCheckHook
 , setuptools
-, torch
+, torch-bin
 , einops
 , lion-pytorch
 , scipy
@@ -79,7 +79,7 @@ buildPythonPackage {
   buildInputs = lib.optionals torch.cudaSupport [ cuda-redist ];
 
   propagatedBuildInputs = [
-    torch
+    torch-bin
   ];
 
   doCheck = false;  # tests require CUDA and also GPU access
