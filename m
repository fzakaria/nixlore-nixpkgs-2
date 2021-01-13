From: "Giorgi Lekveishvili" <giolekva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube3d: k3sVersion 1.19.4-k3s1 -> 1.20.0+k3s2
Date: Wed, 13 Jan 2021 07:54:33 +0000
Message-ID: <109253.patch.5d7b2427bdcc@nixpkgs.nixlore.dev>
In-Reply-To: <109253@nixpkgs.nixlore.dev>
References: <109253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109253/commits/5d7b2427bdcc52378de1048e1b490778507ad47b
X-GitHub-Login: giolekva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kube3d/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
index a97bf509fe46..f38e3135ecb4 100644
--- a/pkgs/applications/networking/cluster/kube3d/default.nix
+++ b/pkgs/applications/networking/cluster/kube3d/default.nix
@@ -1,7 +1,7 @@
 { lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 let
-  k3sVersion = "1.19.4-k3s1";
+  k3sVersion = "1.20.0-k3s2";
 in
 buildGoModule rec {
   pname = "kube3d";
