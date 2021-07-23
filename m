From: "Guilherme" <guilhermehas@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] agdaPackages.cubical: 0.2 -> unstable
Date: Fri, 23 Jul 2021 22:06:27 +0000
Message-ID: <131280.patch.df5e6a36fbe1@nixpkgs.nixlore.dev>
In-Reply-To: <131280@nixpkgs.nixlore.dev>
References: <131280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131280/commits/df5e6a36fbe11f954734e39cd86bfbb857961cd0
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b02ab0438ce..ed1329180b20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19095,7 +19095,6 @@ in
     inherit (haskellPackages) Agda;
   };
   agda = agdaPackages.agda;
-  agda-all = agda.withPackages(p: with p; [ standard-library cubical ]);
 
   ### DEVELOPMENT / LIBRARIES / JAVA
 
