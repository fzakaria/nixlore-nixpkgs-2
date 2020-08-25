From: "Rakesh Gupta" <rakesh.gupta@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fixed
Date: Tue, 25 Aug 2020 11:49:52 +0000
Message-ID: <96273.patch.1a3a3afafcac@nixpkgs.nixlore.dev>
In-Reply-To: <96273@nixpkgs.nixlore.dev>
References: <96273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96273/commits/1a3a3afafcac4d8d5bd7cf47c59e5d80d2365f66
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f4febef93ac..46a181204145 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5095,7 +5095,7 @@ in {
     else
       callPackage ../development/python-modules/numpy { };
 
-  numpy_1_18_5 = callPackage ../development/python-modules/numpy/1.18.5.nix { }
+  numpy_1_18_5 = callPackage ../development/python-modules/numpy/1.18.5.nix { };
 
   numpydoc = callPackage ../development/python-modules/numpydoc { };
 
