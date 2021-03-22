From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
Date: Mon, 22 Mar 2021 15:15:39 +0000
Message-ID: <117239.patch.75e0db58fc31@nixpkgs.nixlore.dev>
In-Reply-To: <117239@nixpkgs.nixlore.dev>
References: <117239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117239/commits/75e0db58fc31477d9f414cff3013de79a8b526a6
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/drone-runner-docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix b/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
index 829908326c1a..a2e7b739718b 100644
--- a/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
+++ b/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
@@ -10,6 +10,7 @@ buildGoModule rec {
     rev = "v${version}";
     sha256 = "sha256-WI3pr0t6EevIBOQwCAI+CY2O8Q7+W/CLDT/5Y0+tduQ=";
   };
+
   vendorSha256 = "15lpdliqz129yq5zgzjvndwdxngxa96g0ska4zkny7ycb3vwq0xm";
 
   meta = with lib; {
