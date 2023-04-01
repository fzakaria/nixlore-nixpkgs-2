From: "Noah Danros" <noah@septus.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] svtplay-dl uppdate to 4.19
Date: Sat, 01 Apr 2023 11:02:01 +0000
Message-ID: <224195.patch.7c990fd089f2@nixpkgs.nixlore.dev>
In-Reply-To: <224195@nixpkgs.nixlore.dev>
References: <224195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224195/commits/7c990fd089f2efa4540a5525a0334f53f32b2da9
X-GitHub-Login: mentallyinspired
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed version number and sha256.
---
 pkgs/tools/misc/svtplay-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
index 0e1a3cfebd8b..c2dab99d1d11 100644
--- a/pkgs/tools/misc/svtplay-dl/default.nix
+++ b/pkgs/tools/misc/svtplay-dl/default.nix
@@ -15,7 +15,7 @@ let
     python pytest nose cryptography pyyaml requests mock requests-mock
     python-dateutil setuptools;
 
-  version = "4.14";
+  version = "4.19";
 
 in
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     owner = "spaam";
     repo = "svtplay-dl";
     rev = version;
-    sha256 = "sha256-jfrzgWlEoct8BJLkteWlYjXR/D4J+ShQhsNPBCN+zeQ=";
+    sha256 = "sha256-gGerRiFqfd6w3lDEN0z0SQkXuRxedagF8jWyT8tZmTs=";
   };
 
   pythonPaths = [ cryptography pyyaml requests ];
