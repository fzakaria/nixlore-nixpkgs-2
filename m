From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia_16: alias to julia_16-bin
Date: Mon, 17 May 2021 18:44:03 +0000
Message-ID: <123395.patch.7e3e7906ac50@nixpkgs.nixlore.dev>
In-Reply-To: <123395@nixpkgs.nixlore.dev>
References: <123395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123395/commits/7e3e7906ac50b487c8314ca877ca58c14989313b
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up to https://github.com/NixOS/nixpkgs/pull/123188. Now that we have binary builds for julia v1.6.x, we should alias `julia_16` to point to `julia_16-bin`.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc5433a2169f..180dbd661ad8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11134,6 +11134,7 @@ in
 
   julia_10-bin = callPackage ../development/compilers/julia/1.0-bin.nix { };
   julia_16-bin = callPackage ../development/compilers/julia/1.6-bin.nix { };
+  julia_16 = julia_16-bin;
 
   julia-lts-bin = julia_10-bin;
   julia-stable-bin = julia_16-bin;
