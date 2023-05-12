From: "Nick Wilburn" <senior.crepe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zarf: 0.26.2 -> 0.26.3
Date: Fri, 12 May 2023 14:33:12 +0000
Message-ID: <231482.patch.e31a5e4c7b12@nixpkgs.nixlore.dev>
In-Reply-To: <231482@nixpkgs.nixlore.dev>
References: <231482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231482/commits/e31a5e4c7b12873c9ad30faf318d7a3b9e7a1a52
X-GitHub-Login: ragingpastry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/zarf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/zarf/default.nix b/pkgs/applications/networking/cluster/zarf/default.nix
index 8ceacdf1261e..f016921539db 100644
--- a/pkgs/applications/networking/cluster/zarf/default.nix
+++ b/pkgs/applications/networking/cluster/zarf/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "zarf";
-  version = "0.26.2";
+  version = "0.26.3";
 
   src = fetchFromGitHub {
     owner = "defenseunicorns";
     repo = "zarf";
     rev = "v${version}";
-    hash = "sha256-45ZGHw/u0IkDJSlNaNg9At4rvBU9+CVix8Bp58hE6gk=";
+    hash = "sha256-gJpXdT0Uj+7UecPPuRphbtbh8v80UztKmiOAP+U7Tpc=";
   };
 
   vendorHash = "sha256-5k2NnQ18bL0v7YHTvw2nz5H5n5DQOmozkUhyf97eKl8=";
