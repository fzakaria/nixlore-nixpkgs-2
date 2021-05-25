From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virt-manager: fix missing cdrtools
Date: Tue, 25 May 2021 18:37:28 +0000
Message-ID: <124408.patch.13f3200cd056@nixpkgs.nixlore.dev>
In-Reply-To: <124408@nixpkgs.nixlore.dev>
References: <124408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124408/commits/13f3200cd056e44886f063e8d785460b172523df
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
