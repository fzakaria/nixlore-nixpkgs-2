From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update python-packages.nix
Date: Tue, 01 Jun 2021 10:34:12 +0000
Message-ID: <125195.patch.705aa2b771c6@nixpkgs.nixlore.dev>
In-Reply-To: <125195@nixpkgs.nixlore.dev>
References: <125195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125195/commits/705aa2b771c65346595135cac706407515e907a8
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16fe08a60668..f95986986d10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8561,8 +8561,6 @@ in {
 
   vega = callPackage ../development/python-modules/vega { };
 
-  keras-preprocessing = callPackage ../development/python-modules/keras-preprocessing { };
-  
   keras-tuner = callPackage ../development/python-modules/keras-tuner { };
 
   vega_datasets = callPackage ../development/python-modules/vega_datasets { };
