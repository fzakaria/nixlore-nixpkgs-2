From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Apply suggestions from code review
Date: Thu, 21 Oct 2021 06:50:30 +0000
Message-ID: <142449.patch.c47960aa934d@nixpkgs.nixlore.dev>
In-Reply-To: <142449@nixpkgs.nixlore.dev>
References: <142449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142449/commits/c47960aa934dcdb3e79e0ef2c8018bc1ce170512
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubecfg/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
index 936ec94bd096..7850dacec1b6 100644
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ b/pkgs/applications/networking/cluster/kubecfg/default.nix
@@ -1,6 +1,4 @@
-{ lib, buildGoPackage, fetchFromGitHub, installShellFiles, ... }:
-
-let version = "0.21.0"; in
+{ lib, buildGoPackage, fetchFromGitHub, installShellFiles }:
 
 buildGoPackage {
   pname = "kubecfg";
