From: "Tristan Pinaudeau" <tristan@tic.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/development/tools/mdfmt/default.nix
Date: Tue, 23 Aug 2022 15:35:32 +0000
Message-ID: <188040.patch.9d610dbb61c2@nixpkgs.nixlore.dev>
In-Reply-To: <188040@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040/commits/9d610dbb61c24bc428035c2c35a0fe82d4dd6fb4
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/tools/mdfmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
index 2a7fbb9b931f..1a145c8d9f08 100644
--- a/pkgs/development/tools/mdfmt/default.nix
+++ b/pkgs/development/tools/mdfmt/default.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule rec {
   pname = "mdfmt";
-  version = "29e3d55";
+  version = "unstable-20181128";
 
   src = fetchFromGitHub {
     owner = "moorereason";
