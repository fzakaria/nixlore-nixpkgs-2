From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ceph: add missing python library
Date: Sat, 21 Jan 2023 00:04:49 +0000
Message-ID: <211849.patch.b3ff26418d38@nixpkgs.nixlore.dev>
In-Reply-To: <211849@nixpkgs.nixlore.dev>
References: <211849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211849/commits/b3ff26418d3831d3d8f15a1edbed95565c09aa2a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required by mgr dashboard module

(cherry picked from commit 2ed8ff81c5660a62c1c85846f6edb4af858b4e3e)
---
 pkgs/tools/filesystems/ceph/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index be7d0dfb3407..bc3a12b935db 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -115,6 +115,7 @@ let
   ceph-python-env = python.withPackages (ps: [
     ps.sphinx
     ps.flask
+    ps.routes
     ps.cython
     ps.setuptools
     ps.virtualenv
