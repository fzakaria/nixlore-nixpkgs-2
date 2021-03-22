From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
Date: Mon, 22 Mar 2021 15:15:37 +0000
Message-ID: <117239.patch.192ac7fb3890@nixpkgs.nixlore.dev>
In-Reply-To: <117239@nixpkgs.nixlore.dev>
References: <117239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117239/commits/192ac7fb3890cbbde44113f14fbbe1a9231303d9
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/drone-runner-docker/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix b/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
index 1fe5f68ec77c..928c670737a4 100644
--- a/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
+++ b/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
@@ -4,14 +4,14 @@ buildGoModule rec {
   pname = "drone-runner-docker";
   version = "1.6.3";
 
-  vendorSha256 = "15lpdliqz129yq5zgzjvndwdxngxa96g0ska4zkny7ycb3vwq0xm";
-
   src = fetchFromGitHub {
     owner = "drone-runners";
     repo = pname;
     rev = "v${version}";
     sha256 = "sha256-WI3pr0t6EevIBOQwCAI+CY2O8Q7+W/CLDT/5Y0+tduQ=";
   };
+  
+  vendorSha256 = "15lpdliqz129yq5zgzjvndwdxngxa96g0ska4zkny7ycb3vwq0xm";
 
   meta = with lib; {
     maintainers = with maintainers; [ endocrimes ];
