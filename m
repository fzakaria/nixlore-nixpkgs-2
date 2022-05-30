From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove bad commit files
Date: Mon, 30 May 2022 18:13:48 +0000
Message-ID: <175505.patch.30d5d66c5ec3@nixpkgs.nixlore.dev>
In-Reply-To: <175505@nixpkgs.nixlore.dev>
References: <175505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175505/commits/30d5d66c5ec34a5ccc1fba53eded76330245c2e6
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcaccdbb5421..1132b6a8e6e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6392,8 +6392,6 @@ in {
 
   pyprecice = callPackage ../development/python-modules/pyprecice { };
 
-  pypsrp = callPackage ../development/python-modules/pypsrp { };
-
   phonopy = callPackage ../development/python-modules/phonopy { };
 
   phpserialize = callPackage ../development/python-modules/phpserialize { };
