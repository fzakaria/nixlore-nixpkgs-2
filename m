From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octant{,-desktop}: mark as vulnerable
Date: Fri, 29 Sep 2023 16:45:56 +0000
Message-ID: <258061.patch.c41af66278c4@nixpkgs.nixlore.dev>
In-Reply-To: <258061@nixpkgs.nixlore.dev>
References: <258061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258061/commits/c41af66278c414ee5e4f792630a2b4e5d3491019
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/octant/default.nix | 1 +
 pkgs/applications/networking/cluster/octant/desktop.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/octant/default.nix b/pkgs/applications/networking/cluster/octant/default.nix
index 733e4c04a9cc..b638a157f261 100644
--- a/pkgs/applications/networking/cluster/octant/default.nix
+++ b/pkgs/applications/networking/cluster/octant/default.nix
@@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ jk ];
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    knownVulnerabilities = [ "CVE-2023-5217" ];
   };
 }
diff --git a/pkgs/applications/networking/cluster/octant/desktop.nix b/pkgs/applications/networking/cluster/octant/desktop.nix
index fc48ce1e9ef4..ef37a73f1b2e 100644
--- a/pkgs/applications/networking/cluster/octant/desktop.nix
+++ b/pkgs/applications/networking/cluster/octant/desktop.nix
@@ -69,6 +69,7 @@ let
     license = licenses.asl20;
     maintainers = with maintainers; [ jk ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    knownVulnerabilities = [ "CVE-2023-5217" ];
   };
 
 in
