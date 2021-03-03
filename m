From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
Date: Wed, 03 Mar 2021 17:09:38 +0000
Message-ID: <115003.patch.efd570f1345f@nixpkgs.nixlore.dev>
In-Reply-To: <115003@nixpkgs.nixlore.dev>
References: <115003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115003/commits/efd570f1345f94a6b85f742f8f10e0baee45b229
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../tools/continuous-integration/drone-runner-exec/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix b/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
index a64667748866..d2cce5abe3cf 100644
--- a/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
+++ b/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
@@ -6,7 +6,7 @@
 
 buildGoModule rec {
   pname = "drone-runner-exec";
-  version = "2020-04-19";
+  version = "unstable-2020-04-19";
 
   src = fetchFromGitHub {
     owner = "drone-runners";
