From: "Pontus Stenetorp" <pontus@stenetorp.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] julia_10-bin and julia_16-bin: update LTS alias
Date: Wed, 01 Dec 2021 17:28:23 +0000
Message-ID: <148170.patch.36afb5849371@nixpkgs.nixlore.dev>
In-Reply-To: <148170@nixpkgs.nixlore.dev>
References: <148170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148170/commits/36afb5849371a1898dc605b0905f4d351cee4b39
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In line with the upstream announcement:

    https://discourse.julialang.org/t/julia-v1-7-0-has-been-released-and-v1-6-is-now-lts/72336
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18d29b659ca1..5c05c1688975 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12442,7 +12442,7 @@ with pkgs;
   julia_16-bin = callPackage ../development/compilers/julia/1.6-bin.nix { };
   julia_17-bin = callPackage ../development/compilers/julia/1.7-bin.nix { };
 
-  julia-lts-bin = julia_10-bin;
+  julia-lts-bin = julia_16-bin;
   julia-stable-bin = julia_17-bin;
   julia-bin = julia-stable-bin;
 
