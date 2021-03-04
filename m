From: "Ralph Amissah" <ralph.amissah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldc: 1.24.0 -> 1.25.1
Date: Thu, 04 Mar 2021 19:52:45 +0000
Message-ID: <115133.patch.9ab76c86abbc@nixpkgs.nixlore.dev>
In-Reply-To: <115133@nixpkgs.nixlore.dev>
References: <115133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115133/commits/9ab76c86abbc37d6f65761c9d8f64ab418db040f
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to current ldc

- fixes issue #114875 broken ldc (D) compiler due to update to
  LLVM 11.1.0 (further discussion in closed pull request #115028)
---
 pkgs/development/compilers/ldc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index e0a689c7fa05..a199747546ab 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "1.24.0";
-  ldcSha256 = "0g5svf55i0kq55q49awmwqj9qi1n907cyrn1vjdjgs8nx6nn35gx";
+  version = "1.25.1";
+  ldcSha256 = "sha256-DjcW/pknvpEmTR/eXEEHECb2xEJic16evaU4CJthLUA=";
 }
