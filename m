From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpipe: 24.13 -> 24.15
Date: Sun, 13 Dec 2026 01:15:53 +0000
Message-ID: <601626.patch.bb98b12f9dae@nixpkgs.nixlore.dev>
In-Reply-To: <601626@nixpkgs.nixlore.dev>
References: <601626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601626/commits/bb98b12f9daecd5b46f173b6933d1b405ecef19d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpipe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index b54fe24572bc..df77d98078ab 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -39,7 +39,7 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-u/gNQEI+lmpKVsyVW/0ZYyvJPs+pmWF4DjohwTl/FdY=";
+      x86_64-linux = "sha256-L1dGNayHfzbdJ2IaHbd/wUdDo10MyYqYdTBT4gupqUk=";
     }
     .${system} or throwSystem;
 
@@ -48,7 +48,7 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "xpipe";
-  version = "24.13";
+  version = "24.15";
 
   src = fetchzip {
     url = "https://github.com/xpipe-io/xpipe/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";
