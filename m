From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] hydraUnstable: 2021-03-29 -> 2021-04-29
Date: Tue, 04 May 2021 21:27:40 +0000
Message-ID: <121739.patch.f08c8dc7899e@nixpkgs.nixlore.dev>
In-Reply-To: <121739@nixpkgs.nixlore.dev>
References: <121739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121739/commits/f08c8dc7899e1d3deff137d7622e6df2e2deb04a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required to work with the latest nixUnstable

(cherry picked from commit bdc95ab29eaaf4efaf2ae1170cb6458f00a41bab)
---
 pkgs/development/tools/misc/hydra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index 94176ed95ce7..3f8a30c87260 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -24,12 +24,12 @@
   # so when having an older version, `pkgs.hydra-migration` should be deployed first.
 
   hydra-unstable = callPackage ./common.nix {
-    version = "2021-03-10";
+    version = "2021-04-29";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "hydra";
-      rev = "930f05c38eeac63ad6c3e3250de2667e2df2e96e";
-      sha256 = "06s2lg119p96i1j4rdbg3z097n25bgvq8ljdn4vcwcw3yz0lnswm";
+      rev = "6047b1dd04d44acff9343b6b971ab609b73099d5";
+      sha256 = "sha256-E7JOHhSd4gIzE6FvSZVMxZE9WagbBkrfZVoibkanaYE=";
     };
     nix = nixFlakes;
 
