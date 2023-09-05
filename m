From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] multus-cni: 3.9.3 -> 4.0.2
Date: Tue, 05 Sep 2023 09:32:56 +0000
Message-ID: <253393.patch.bbaa8ee8bd96@nixpkgs.nixlore.dev>
In-Reply-To: <253393@nixpkgs.nixlore.dev>
References: <253393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253393/commits/bbaa8ee8bd968c992993bdf17e5ca65d0dbeb032
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/multus-cni/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/multus-cni/default.nix b/pkgs/applications/networking/cluster/multus-cni/default.nix
index 5beb7a955f295..cc763d5623b0f 100644
--- a/pkgs/applications/networking/cluster/multus-cni/default.nix
+++ b/pkgs/applications/networking/cluster/multus-cni/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "multus-cni";
-  version = "3.9.3";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "k8snetworkplumbingwg";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-43cFBrFM2jvD/SJ+QT1JQkr593jkdzAAvYlVUAQArEw=";
+    sha256 = "sha256-Q6ACXOv1E3Ouki4ksdlUZFbWcDgo9xbCiTfEiVG5l18=";
   };
 
   ldflags = [
