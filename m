From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine{Unstable,Staging}: 8.3 -> 8.5
Date: Sat, 01 Apr 2023 16:31:17 +0000
Message-ID: <224239.patch.7ccb7b1d33ee@nixpkgs.nixlore.dev>
In-Reply-To: <224239@nixpkgs.nixlore.dev>
References: <224239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224239/commits/7ccb7b1d33ee13b98c539d8f8c5d10831cda6802
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.winehq.org/announce/8.4
https://www.winehq.org/announce/8.5
---
 pkgs/applications/emulators/wine/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 43863f73e521..fcaa29360124 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -73,9 +73,9 @@ in rec {
 
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the hash for staging as well.
-    version = "8.3";
+    version = "8.5";
     url = "https://dl.winehq.org/wine/source/8.x/wine-${version}.tar.xz";
-    hash = "sha256-QQJpAAKSw7+t0lYf3eBtm8sryVi0mwPpY/FBd6J2MfA=";
+    hash = "sha256-wJdmQBswu0JeEy4RSyba+kJ2SX5AzL4V+3fnUfsJvhc=";
     inherit (stable) gecko32 gecko64 patches;
 
     mono = fetchurl rec {
@@ -105,7 +105,7 @@ in rec {
   staging = fetchFromGitHub rec {
     # https://github.com/wine-staging/wine-staging/releases
     inherit (unstable) version;
-    hash = "sha256-b49WFyiEbkJFUp1n9rz+A1c6iseSfV+5DrpA6AwKa+4=";
+    hash = "sha256-vHV7x2U9B4P0E4tcQuMXHSS4NqN7rlnhC6v/t+0Qlh0=";
     owner = "wine-staging";
     repo = "wine-staging";
     rev = "v${version}";
