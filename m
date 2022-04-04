From: "Tomas Morstein" <nix@fooboo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] yottadb: update to r1.38
Date: Mon, 04 Apr 2022 18:51:57 +0000
Message-ID: <167220.patch.e238c76f4e32@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/e238c76f4e32441ed55552b670b7071a26c79c12
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/yottadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
index 12fb974b55bf..90049e0c5294 100644
--- a/pkgs/development/yottadb/default.nix
+++ b/pkgs/development/yottadb/default.nix
@@ -28,14 +28,14 @@
 
 stdenv.mkDerivation rec {
   pname = "yottadb";
-  version = "1.36";
+  version = "1.38";
 
   src = fetchFromGitLab {
     owner = "YottaDB";
     repo = "DB/YDB";
     rev = "r${version}";
     leaveDotGit = true;
-    hash = "sha256-8KAvCkMvUyDU1xU+g94/YwHEQpM8249c8qF1GrPqFBA=";
+    hash = "sha256-k6kAIdPW75cqdT+dXqjlS8TpT2NjQYBTceDzMvWD/oE=";
   };
 
   enableParallelBuilding = true;
