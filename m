From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virt-manager: fix missing cdrtools
Date: Sat, 29 May 2021 00:50:52 +0000
Message-ID: <124821.patch.84fd85863388@nixpkgs.nixlore.dev>
In-Reply-To: <124821@nixpkgs.nixlore.dev>
References: <124821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124821/commits/84fd85863388fbd51aa0753dd4848fc21d1ed616
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13f3200cd056e44886f063e8d785460b172523df)
---
 pkgs/applications/virtualization/virt-manager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 4d74b5d66102..2bdfcb3d11e4 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages;
     [
-      pygobject3 ipaddress libvirt libxml2 requests
+      pygobject3 ipaddress libvirt libxml2 requests cdrtools
     ];
 
   patchPhase = ''
