From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinocchio: 2.6.12 -> 2.6.13
Date: Sat, 14 Jan 2023 07:03:41 +0000
Message-ID: <210645.patch.9efbbe40e148@nixpkgs.nixlore.dev>
In-Reply-To: <210645@nixpkgs.nixlore.dev>
References: <210645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210645/commits/9efbbe40e14837160bec0b22ff1fe45b16f9c358
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pinocchio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
index 8b48e74476a6..28e3cfe1d1c2 100644
--- a/pkgs/development/libraries/pinocchio/default.nix
+++ b/pkgs/development/libraries/pinocchio/default.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation rec {
   pname = "pinocchio";
-  version = "2.6.12";
+  version = "2.6.13";
 
   src = fetchFromGitHub {
     owner = "stack-of-tasks";
     repo = pname;
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-DJX/njNX8l7ngSl3yCeN7ZoQaH65pQTsZrKwmY7EZ+E=";
+    sha256 = "sha256-oEwRCM3sNrGYtKnghXzQ1ZxzA/uTLjDWkKojOQyb3Vc=";
   };
 
   # error: use of undeclared identifier '__sincos'
