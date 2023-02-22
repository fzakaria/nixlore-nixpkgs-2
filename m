From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/78] systemd: 251.11 -> 251.12
Date: Wed, 22 Feb 2023 21:38:20 +0000
Message-ID: <217748.patch.40bc3334541a@nixpkgs.nixlore.dev>
In-Reply-To: <217748@nixpkgs.nixlore.dev>
References: <217748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217748/commits/40bc3334541a8ac8a277c5365640c6a28504529d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/systemd/systemd-stable/compare/v251.11...v251.12
Commits: 48
Files changed: 48
---
 pkgs/os-specific/linux/systemd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a78105013232..22cb8f7cb0a2 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -122,7 +122,7 @@ assert withHomed -> withCryptsetup;
 let
   wantCurl = withRemote || withImportd;
   wantGcrypt = withResolved || withImportd;
-  version = "251.11";
+  version = "251.12";
 
   # Bump this variable on every (major) version change. See below (in the meson options list) for why.
   # command:
@@ -139,7 +139,7 @@ stdenv.mkDerivation {
     owner = "systemd";
     repo = "systemd-stable";
     rev = "v${version}";
-    sha256 = "sha256-eT0n8q/nYeDhQrFwDf/U0g7MyWDuV+c4LhFdkbqUPGA=";
+    sha256 = "sha256-WZl9xVVIUW9hgtklZrSgwQhdpKgomEdNFeosV8DR3mI=";
   };
 
   # On major changes, or when otherwise required, you *must* reformat the patches,
