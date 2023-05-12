From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-actions-runner: 0.1.2 -> 0.1.8
Date: Fri, 12 May 2023 16:14:26 +0000
Message-ID: <231498.patch.5986bdd35e13@nixpkgs.nixlore.dev>
In-Reply-To: <231498@nixpkgs.nixlore.dev>
References: <231498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231498/commits/5986bdd35e13ce10c6dac612e5c7266ff7e2529e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitea.com/gitea/act_runner/releases/tag/v0.1.3
https://gitea.com/gitea/act_runner/releases/tag/v0.1.4
https://gitea.com/gitea/act_runner/releases/tag/v0.1.5
https://gitea.com/gitea/act_runner/releases/tag/v0.1.6
https://gitea.com/gitea/act_runner/releases/tag/v0.1.7
https://gitea.com/gitea/act_runner/releases/tag/v0.1.8
---
 .../continuous-integration/gitea-actions-runner/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
index b2dad1070c87..f445f00ea222 100644
--- a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
@@ -5,17 +5,17 @@
 
 buildGoModule rec {
   pname = "gitea-actions-runner";
-  version = "0.1.2";
+  version = "0.1.8";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "act_runner";
     rev = "v${version}";
-    hash = "sha256-0wLBFZdFaGTselRZIJ809wHQFhAjt4sdmZp12LQOB9I=";
+    hash = "sha256-J67g0jy/5Dfmvu3bSPqH+r9+MuLyl2lZyEZrOovfNJI=";
   };
 
-  vendorHash = "sha256-GBqt5qSM2mDAS7klWdJiC6t5HaVKaP0PjecYnHZBzrc=";
+  vendorHash = "sha256-Ik4n1oB6MWE2djcM5CdDhJKx4IJsZu7eJr5St+T67B4=";
 
   ldflags = [
     "-s"
