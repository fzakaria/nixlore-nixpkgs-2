From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ldtk: 1.2.5 -> 1.3.0
Date: Sat, 14 Jan 2023 10:31:38 +0000
Message-ID: <210675.patch.cde25782ecef@nixpkgs.nixlore.dev>
In-Reply-To: <210675@nixpkgs.nixlore.dev>
References: <210675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210675/commits/cde25782ecefdc6f91c38bf61d49a21c8a59b629
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d136b7467bd2bde6338ab98cff8056499c7e83e)
---
 pkgs/applications/editors/ldtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
index 3e6346f57e41..8d6ec620e5c4 100644
--- a/pkgs/applications/editors/ldtk/default.nix
+++ b/pkgs/applications/editors/ldtk/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ldtk";
-  version = "1.2.5";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://github.com/deepnight/ldtk/releases/download/v${version}/ubuntu-distribution.zip";
-    sha256 = "sha256-kx4GOENYYbS09HxAiCCvqm/ztc32sdB39W8uv6D+R+A=";
+    hash = "sha256-2gGxl6l7J/L0CfMJk6PVmc1ABQISzAnjKDJgnMyx2PM=";
   };
 
   nativeBuildInputs = [ unzip makeWrapper copyDesktopItems appimage-run ];
