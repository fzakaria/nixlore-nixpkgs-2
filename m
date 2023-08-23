From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] workstyle: unstable-2021-05-09 -> 8bde72d9a9dd67e0fc7c0545faca53df23ed3753
Date: Wed, 23 Aug 2023 11:46:54 +0000
Message-ID: <250962.patch.cea964982145@nixpkgs.nixlore.dev>
In-Reply-To: <250962@nixpkgs.nixlore.dev>
References: <250962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250962/commits/cea964982145f6ba8c7c7fdc68f25bf333a4e3c2
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pierrechevalier83/workstyle/compare/f2023750d802259ab3ee7d7d1762631ec157a0b1...8bde72d9a9dd67e0fc7c0545faca53df23ed3753
---
 pkgs/applications/window-managers/i3/workstyle.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/workstyle.nix b/pkgs/applications/window-managers/i3/workstyle.nix
index 3f7c252c2c33b..7d3d75333421a 100644
--- a/pkgs/applications/window-managers/i3/workstyle.nix
+++ b/pkgs/applications/window-managers/i3/workstyle.nix
@@ -5,7 +5,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "workstyle";
-  version = "unstable-2021-05-09";
+  version = "8bde72d9a9dd67e0fc7c0545faca53df23ed3753";
 
   src = fetchFromGitHub {
     owner = "pierrechevalier83";
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "04xds691sw4pi2nq8xvdhn0312wwia60gkd8b1bjqy11zrqbivbx";
   };
 
-  cargoSha256 = "0xwv8spr96z4aimjlr15bhwl6i3zqp7jr45d9zr3sbi9d8dbdja2";
+  cargoSha256 = "sha256-sefZLI9btbS3SwNL2x20WDtO1yR1jBCT3D85c6V9YGE=";
 
   doCheck = false; # No tests
 
