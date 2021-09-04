From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base16-shell-preview: 0.3.0 -> 1.0.0
Date: Sat, 04 Sep 2021 02:39:33 +0000
Message-ID: <136649.patch.f84e68637df4@nixpkgs.nixlore.dev>
In-Reply-To: <136649@nixpkgs.nixlore.dev>
References: <136649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136649/commits/f84e68637df449a9160e1688141a148e4cd5d5ba
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/base16-shell-preview/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/base16-shell-preview/default.nix b/pkgs/misc/base16-shell-preview/default.nix
index 15e0596e4103..c5b806d65e5a 100644
--- a/pkgs/misc/base16-shell-preview/default.nix
+++ b/pkgs/misc/base16-shell-preview/default.nix
@@ -2,12 +2,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "base16-shell-preview";
-  version = "0.3.0";
+  version = "1.0.0";
 
   src = python3Packages.fetchPypi {
     inherit version;
     pname = "base16_shell_preview";
-    sha256 = "0x2fbicrcqgf2dl7dqzm14dz08vjjziabaaw33wah3v9wv4rw7jq";
+    sha256 = "098f3z81g3acgcrisipz0nh17n9kx7ld6h8dg26qz3nx31pngsxd";
   };
 
   # No tests
