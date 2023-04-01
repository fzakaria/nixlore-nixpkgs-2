From: "Noah Danros" <noah@septus.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bumbing up to v20
Date: Sat, 01 Apr 2023 11:02:02 +0000
Message-ID: <224195.patch.e65d2610babd@nixpkgs.nixlore.dev>
In-Reply-To: <224195@nixpkgs.nixlore.dev>
References: <224195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224195/commits/e65d2610babd19d77a799a0c41335b06f7e9c3e6
X-GitHub-Login: mentallyinspired
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/svtplay-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
index c2dab99d1d11..5aae4573e2e1 100644
--- a/pkgs/tools/misc/svtplay-dl/default.nix
+++ b/pkgs/tools/misc/svtplay-dl/default.nix
@@ -15,7 +15,7 @@ let
     python pytest nose cryptography pyyaml requests mock requests-mock
     python-dateutil setuptools;
 
-  version = "4.19";
+  version = "4.20";
 
 in
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     owner = "spaam";
     repo = "svtplay-dl";
     rev = version;
-    sha256 = "sha256-gGerRiFqfd6w3lDEN0z0SQkXuRxedagF8jWyT8tZmTs=";
+    sha256 = "sha256-nG4ErqQC7GZDLClqcE3cliXxowzCku/SnB39AVIqkNw=";
   };
 
   pythonPaths = [ cryptography pyyaml requests ];
