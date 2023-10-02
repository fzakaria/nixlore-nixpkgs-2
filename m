From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldmud: 3.6.6 -> 3.6.7
Date: Mon, 02 Oct 2023 21:18:04 +0000
Message-ID: <258665.patch.5eb4f4936d76@nixpkgs.nixlore.dev>
In-Reply-To: <258665@nixpkgs.nixlore.dev>
References: <258665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258665/commits/5eb4f4936d761f6aaf7c4af3adbdbaa40e58c95f
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the LDMud game driver from v3.6.6 to v3.6.7. See the upstream
release announcement[0] for more information.

[0]: https://groups.google.com/g/ldmud-talk/c/6MYL6C9E2fA/m/54NWrg07AQAJ
---
 pkgs/games/ldmud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
index e676ce1a5cd7..41348fa0bcfa 100644
--- a/pkgs/games/ldmud/default.nix
+++ b/pkgs/games/ldmud/default.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ldmud";
-  version = "3.6.6";
+  version = "3.6.7";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-2TaFt+T9B5Df6KWRQcbhY1E1D6NISb0oqLgyX47f5lI=";
+    sha256 = "sha256-PkrjP7tSZMaj61Hsn++7+CumhqFPLbf0+eAI6afP9HA=";
   };
 
   sourceRoot = "${src.name}/src";
