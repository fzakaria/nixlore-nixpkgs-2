From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glooctl: 1.10.8 -> 1.10.9
Date: Fri, 18 Feb 2022 09:50:54 +0000
Message-ID: <160592.patch.d6338b3f0c68@nixpkgs.nixlore.dev>
In-Reply-To: <160592@nixpkgs.nixlore.dev>
References: <160592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160592/commits/d6338b3f0c687d3a24e95e04cac86545ef62294b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/glooctl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/glooctl/default.nix b/pkgs/applications/networking/cluster/glooctl/default.nix
index 49a53e84e25c..f69ec2f42993 100644
--- a/pkgs/applications/networking/cluster/glooctl/default.nix
+++ b/pkgs/applications/networking/cluster/glooctl/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "glooctl";
-  version = "1.10.8";
+  version = "1.10.9";
 
   src = fetchFromGitHub {
     owner = "solo-io";
     repo = "gloo";
     rev = "v${version}";
-    sha256 = "sha256-D6UWwR+cs/pGLBOIky34g253xMxWygczbmjtg8ixNoQ=";
+    sha256 = "sha256-NHBsqACUxXMgoUfJZv5aH8yuiYwecARGhVHkXTnR1iE=";
   };
 
   subPackages = [ "projects/gloo/cli/cmd" ];
