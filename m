From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lfs: 2.2.0 -> 2.3.0
Date: Sun, 27 Feb 2022 21:55:59 +0000
Message-ID: <162124.patch.8c2ba9c5818c@nixpkgs.nixlore.dev>
In-Reply-To: <162124@nixpkgs.nixlore.dev>
References: <162124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162124/commits/8c2ba9c5818c1d510748eeaa50efab6d929c23ea
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/lfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/lfs/default.nix b/pkgs/tools/filesystems/lfs/default.nix
index 73ccd29ad51e..8860e77666a5 100644
--- a/pkgs/tools/filesystems/lfs/default.nix
+++ b/pkgs/tools/filesystems/lfs/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lfs";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-q8ekLh0pw+kMIE2SP3cBgrMTfMjY5zRWR58mq5bbB8U=";
+    sha256 = "sha256-c52ArXTpzGlY4+yXY1hQfZxoFvgRfpzMRqnF36DHaaI=";
   };
 
-  cargoSha256 = "sha256-eZM48OyYgEJl71I2iu52hKwjDrbSelR4JH/se79bBDs=";
+  cargoSha256 = "sha256-iQqEkyG+tg0l7I9fp2bT5KKzR9047c5xj4QuhWncNuE=";
 
   meta = with lib; {
     description = "Get information on your mounted disks";
