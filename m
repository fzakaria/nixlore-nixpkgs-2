From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] systemd: 253.1 -> 253.2
Date: Thu, 06 Apr 2023 19:45:24 +0000
Message-ID: <225035.patch.a9bd90870982@nixpkgs.nixlore.dev>
In-Reply-To: <225035@nixpkgs.nixlore.dev>
References: <225035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225035/commits/a9bd908709826ef1d1319cb4001a8088e97ab5bb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/systemd/systemd-stable/compare/v253.1...v253.2
Commits: 81
Files changed: 113
---
 pkgs/os-specific/linux/systemd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 22a0d9fc8728..38052ed4768d 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -139,7 +139,7 @@ assert withHomed -> withPam;
 let
   wantCurl = withRemote || withImportd;
   wantGcrypt = withResolved || withImportd;
-  version = "253.1";
+  version = "253.2";
 
   # Bump this variable on every (major) version change. See below (in the meson options list) for why.
   # command:
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "systemd";
     repo = "systemd-stable";
     rev = "v${version}";
-    hash = "sha256-PyAhkLxDkT5gVocCXh8bst6PBgguASjnA82xinQOtjw=";
+    hash = "sha256-gtJEHLSeJoOSFnutn/+wM27sV9JiV5afsykyUd+XDKQ=";
   };
 
   # On major changes, or when otherwise required, you *must* reformat the patches,
