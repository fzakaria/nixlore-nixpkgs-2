From: "koral" <mail@cmoreau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lfs: 1.0.0 -> 1.1.0
Date: Sun, 10 Oct 2021 11:37:55 +0000
Message-ID: <141178.patch.49377637bc54@nixpkgs.nixlore.dev>
In-Reply-To: <141178@nixpkgs.nixlore.dev>
References: <141178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141178/commits/49377637bc5452783c3464c76cd88e6da56b517d
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/lfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/lfs/default.nix b/pkgs/tools/filesystems/lfs/default.nix
index e3cf4a30829b..bd986ff58e74 100644
--- a/pkgs/tools/filesystems/lfs/default.nix
+++ b/pkgs/tools/filesystems/lfs/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lfs";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = pname;
     rev = "v${version}";
-    sha256 = "Aljel9ZlxoX/kubTrcr5WQjaW3YTZL6W5Gl/hVlkuWQ=";
+    sha256 = "gez5q1niIhzWJpsEkbVRuQFILo3tTO8aJq7ewZArJ5M=";
   };
 
-  cargoSha256 = "9LOWKBd2pKLBc+VRi87rz5X6WGqD/UcgvhrUmqy3LTQ=";
+  cargoSha256 = "2U1xDG4bTimtmjwZ1z9ErlaOcBNJdRcHlEWVaiGg01M=";
 
   meta = with lib; {
     description = "Get information on your mounted disks";
