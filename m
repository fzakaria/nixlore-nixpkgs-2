From: "Robin Stumm" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ceph: comment where to find python dependencies
Date: Sat, 21 Jan 2023 00:04:50 +0000
Message-ID: <211849.patch.442e7ae79c67@nixpkgs.nixlore.dev>
In-Reply-To: <211849@nixpkgs.nixlore.dev>
References: <211849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211849/commits/442e7ae79c67e4d3727011a08eca25f245bc5e30
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
(cherry picked from commit c590d510379f99c6037c0657e38962f89a84ed92)
---
 pkgs/tools/filesystems/ceph/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index bc3a12b935db..922586b323f5 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -113,6 +113,7 @@ let
   };
 
   ceph-python-env = python.withPackages (ps: [
+    # Check .requires files below https://github.com/ceph/ceph/tree/main/debian for dependencies
     ps.sphinx
     ps.flask
     ps.routes
