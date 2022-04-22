From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd: 0.29.1 -> 0.29.2
Date: Fri, 22 Apr 2022 02:43:05 +0000
Message-ID: <169679.patch.331256596ecf@nixpkgs.nixlore.dev>
In-Reply-To: <169679@nixpkgs.nixlore.dev>
References: <169679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169679/commits/331256596ecf8d580370323a48ea3814243b6aa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/fluxcd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
index 5dc342247421..0f03f10868a9 100644
--- a/pkgs/applications/networking/cluster/fluxcd/default.nix
+++ b/pkgs/applications/networking/cluster/fluxcd/default.nix
@@ -1,9 +1,9 @@
 { lib, buildGoModule, fetchFromGitHub, fetchzip, installShellFiles }:
 
 let
-  version = "0.29.1";
-  sha256 = "0sqavlylkbcgk9yfblh85rfi3lxv23rlcrq8cw1ikn832gncg7dk";
-  manifestsSha256 = "1ph0qbjc1l3h5n0myza3dw71x30iva34nx6f7vfiy8fpapcf1qbi";
+  version = "0.29.2";
+  sha256 = "1pvskhbr3hl335msydp5k7lw69ab36nm0gsbqyvasndiaxnfrb6i";
+  manifestsSha256 = "0mdrq6klxsd685033wmp6p0wmdlz9mz0z7klmi2ps85pdzcm6s6a";
 
   manifests = fetchzip {
     url =
@@ -23,7 +23,7 @@ in buildGoModule rec {
     inherit sha256;
   };
 
-  vendorSha256 = "sha256-v208yuWWPzLxrbkgXikE2PiFv9NXNEG4K1zrLHyaleI=";
+  vendorSha256 = "sha256-u1ConjCmnisIqxKN3JG1bE/x82a58Xaoy79NtysfuwM=";
 
   postUnpack = ''
     cp -r ${manifests} source/cmd/flux/manifests
