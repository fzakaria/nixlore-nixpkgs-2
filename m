From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
Date: Mon, 16 May 2022 21:38:43 +0000
Message-ID: <173311.patch.27a581c8f67e@nixpkgs.nixlore.dev>
In-Reply-To: <173311@nixpkgs.nixlore.dev>
References: <173311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173311/commits/27a581c8f67e8d4add71643ed076be5e865d8520
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/buildkite-cli/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix b/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
index 5b5978a8695c..116cb78d78b0 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
@@ -16,7 +16,7 @@ buildGoModule rec {
   doCheck = false;
 
   postPatch = ''
-    patchShebangs ".buildkite/steps/{lint,run-local}.sh"
+    patchShebangs .buildkite/steps/{lint,run-local}.sh
   '';
 
   subPackages = [ "cmd/bk" ];
