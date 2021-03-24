From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixUnstable: pre20210317_8a5203d -> pre20210324_d1cb956
Date: Wed, 24 Mar 2021 14:14:31 +0000
Message-ID: <117471.patch.518d950b8801@nixpkgs.nixlore.dev>
In-Reply-To: <117471@nixpkgs.nixlore.dev>
References: <117471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117471/commits/518d950b88016570770d8e439da9c099e86501c3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To bring back `nix flake info`.
---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 352a6a546656..b74c54278816 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -213,13 +213,13 @@ in rec {
 
   nixUnstable = lib.lowPrio (callPackage common rec {
     name = "nix-2.4${suffix}";
-    suffix = "pre20210317_8a5203d";
+    suffix = "pre20210324_d1cb956";
 
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "8a5203d3b836497c2c5f157f85008aa8bcb6a1d2";
-      sha256 = "IMzdmoWAX6Lerhslsf7h2814xjJolPnl2bICDixRgdk=";
+      rev = "d1cb956bf2e417baa08e55699a57c2bde3adf7d3";
+      sha256 = "06sh08v4bf1rfvgchgpld3gbyg477bz8pc0wh9pffvlz6w5g73xf";
     };
 
     inherit storeDir stateDir confDir boehmgc;
