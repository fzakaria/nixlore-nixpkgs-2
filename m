From: "Lewis Arias" <lewisgarias@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sm64ex: unstable-2022-12-19 -> unstable-2023-07-01
Date: Fri, 04 Aug 2023 21:33:19 +0000
Message-ID: <247227.patch.6560fb9fb42d@nixpkgs.nixlore.dev>
In-Reply-To: <247227@nixpkgs.nixlore.dev>
References: <247227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247227/commits/6560fb9fb42d67166dcff259b306c2101c029f93
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sm64ex/sm64ex.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/sm64ex/sm64ex.nix b/pkgs/games/sm64ex/sm64ex.nix
index ddac79697c6f..af8673d2c967 100644
--- a/pkgs/games/sm64ex/sm64ex.nix
+++ b/pkgs/games/sm64ex/sm64ex.nix
@@ -4,13 +4,13 @@
 
 callPackage ./generic.nix {
   pname = "sm64ex";
-  version = "unstable-2022-12-19";
+  version = "unstable-2023-07-01";
 
   src = fetchFromGitHub {
     owner = "sm64pc";
     repo = "sm64ex";
-    rev = "afc7e8da695bdf1aea5400a0d5c8b188d16a2088";
-    sha256 = "sha256-TbA9yGPtP2uGsxN3eFaQwFeNjAjZ5hSk8Qmx1pRQxf8=";
+    rev = "54cd27ccee45a2403b45f07a00d6043c51149969";
+    sha256 = "sha256-inKwdZR4v+tLmfY+rU+fIUdmGX3jCSBMMBqNcdfXHko=";
   };
 
   extraMeta = {
