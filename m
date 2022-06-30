From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] s6-linux-init: 1.0.7.3 -> 1.0.8.0
Date: Thu, 30 Jun 2022 05:30:00 +0000
Message-ID: <179668.patch.7429e2ca2f4f@nixpkgs.nixlore.dev>
In-Reply-To: <179668@nixpkgs.nixlore.dev>
References: <179668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179668/commits/7429e2ca2f4fe1329deb0f03ad03ced4b26c8bf5
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/s6-linux-init/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/s6-linux-init/default.nix b/pkgs/os-specific/linux/s6-linux-init/default.nix
index 199442b65daa..27773a90e283 100644
--- a/pkgs/os-specific/linux/s6-linux-init/default.nix
+++ b/pkgs/os-specific/linux/s6-linux-init/default.nix
@@ -4,8 +4,8 @@ with skawarePackages;
 
 buildPackage {
   pname = "s6-linux-init";
-  version = "1.0.7.3";
-  sha256 = "sha256-yQblfr/jANwXz7+5wlSvWZaHYt/RYr/gZLTOK9aVp3Y=";
+  version = "1.0.8.0";
+  sha256 = "sha256-kgVaeWTPZmBAZq2WSiwjku58XmSCG+AxRsE0Hg2MPcY=";
 
   description = "A set of minimalistic tools used to create a s6-based init system, including a /sbin/init binary, on a Linux kernel";
   platforms = lib.platforms.linux;
