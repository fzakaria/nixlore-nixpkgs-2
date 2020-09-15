From: "Ahmad Jagot" <ahmadjagot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f2fs-tools: 1.13.0 -> 1.14.0
Date: Tue, 15 Sep 2020 17:41:01 +0000
Message-ID: <98056.patch.8412dc00843a@nixpkgs.nixlore.dev>
In-Reply-To: <98056@nixpkgs.nixlore.dev>
References: <98056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98056/commits/8412dc00843abd1160aca98c0c4a3f0048b76b6c
X-GitHub-Login: anoother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow use of 'compression' option on volume creation, supported at
mount-time in kernels 5.6+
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
