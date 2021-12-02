From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4: 2020.1.2007551 -> 2020.1.2179737
Date: Thu, 02 Dec 2021 04:10:33 +0000
Message-ID: <148241.patch.9bf94fe7f5ff@nixpkgs.nixlore.dev>
In-Reply-To: <148241@nixpkgs.nixlore.dev>
References: <148241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148241/commits/9bf94fe7f5ff416a8ab6c4b50cd988206df70ba9
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/p4/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
index fd369601c6c4..fb21d780112b 100644
--- a/pkgs/applications/version-management/p4/default.nix
+++ b/pkgs/applications/version-management/p4/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "p4";
-  version = "2020.1.2007551";
+  version = "2020.1.2179737";
 
   src = fetchurl {
-    url = "https://cdist2.perforce.com/perforce/r20.1/bin.linux26x86_64/helix-core-server.tgz";
-    sha256 = "0ly9b838zrpp6841fzapizdd3xmria55bwfrh2j29qwxiwzqj80y";
+    url = "https://www.perforce.com/downloads/perforce/r21.1/bin.linux26x86/helix-core-server.tgz";
+    sha256 = "1fr4nidbqcxhpkx41j6c2garx4vxywqcr7a8jm37nxy7ihly00vd";
   };
 
   sourceRoot = ".";
