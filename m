From: "Ahmad Jagot" <ahmadjagot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f2fs-tools: 1.13.0 -> 1.14.0
Date: Thu, 12 Nov 2020 02:06:00 +0000
Message-ID: <103527.patch.06ded01ce056@nixpkgs.nixlore.dev>
In-Reply-To: <103527@nixpkgs.nixlore.dev>
References: <103527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103527/commits/06ded01ce05663438f8711017f937d91a759e20d
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow use of 'compression' option on volume creation, supported at
mount-time in kernels 5.6+

(cherry picked from commit b467630062f6dac3cebc205b8e1b42566ba218cb)
---
 pkgs/tools/filesystems/f2fs-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/f2fs-tools/default.nix b/pkgs/tools/filesystems/f2fs-tools/default.nix
index 2ab168a19a5a..af30751b885b 100644
--- a/pkgs/tools/filesystems/f2fs-tools/default.nix
+++ b/pkgs/tools/filesystems/f2fs-tools/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "f2fs-tools";
-  version = "1.13.0";
+  version = "1.14.0";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs-tools.git";
     rev = "refs/tags/v${version}";
-    sha256 = "0h6wincsvg6s232ajxblg66r5nx87v00a4w7xkbxgbl1qyny477j";
+    sha256 = "06ss05n87i1c3149qb3n7j1qp2scv3g2adx0v6ljkl59ab9b5saj";
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
