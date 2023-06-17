From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yewtube: 2.10.2 -> 2.10.4
Date: Sat, 17 Jun 2023 01:23:37 +0000
Message-ID: <238175.patch.4b1fd028f02e@nixpkgs.nixlore.dev>
In-Reply-To: <238175@nixpkgs.nixlore.dev>
References: <238175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238175/commits/4b1fd028f02e09181c41adaba677cdf4a1edc649
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mps-youtube/yewtube/compare/refs/tags/v2.10.2...v2.10.4
(cherry picked from commit 186ba75cfe6fe145d53312fc16ed76fd76b70c33)
---
 pkgs/applications/misc/yewtube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yewtube/default.nix b/pkgs/applications/misc/yewtube/default.nix
index 6f56dd8ff4e0..b6dfbafb1cdf 100644
--- a/pkgs/applications/misc/yewtube/default.nix
+++ b/pkgs/applications/misc/yewtube/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "yewtube";
-  version = "2.10.2";
+  version = "2.10.4";
 
   src = fetchFromGitHub {
     owner = "mps-youtube";
     repo = "yewtube";
     rev = "refs/tags/v${version}";
-    hash = "sha256-yqztce6t7VTtrumxbhbikYY54FiyUaegBPYSnF4wTkU=";
+    hash = "sha256-v0ePyY+7GUlnv1WLKn7GuIv+A2QdXObRnTyMkk5hI1U=";
   };
 
   postPatch = ''
