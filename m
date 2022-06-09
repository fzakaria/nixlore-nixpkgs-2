From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mmc-utils: update homepage and src URL
Date: Thu, 09 Jun 2022 11:25:25 +0000
Message-ID: <177016.patch.636956626d12@nixpkgs.nixlore.dev>
In-Reply-To: <177016@nixpkgs.nixlore.dev>
References: <177016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177016/commits/636956626d125a787c6fb3a5e80d001f44b8f9e0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are also used by Debian.
---
 pkgs/os-specific/linux/mmc-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/mmc-utils/default.nix b/pkgs/os-specific/linux/mmc-utils/default.nix
index 7430182e5d2e..ae13cc299eb1 100644
--- a/pkgs/os-specific/linux/mmc-utils/default.nix
+++ b/pkgs/os-specific/linux/mmc-utils/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
   version = "2021-05-11";
 
   src = fetchgit {
-    url = "git://git.kernel.org/pub/scm/linux/kernel/git/cjb/mmc-utils.git";
+    url = "git://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git";
     rev = "43282e80e174cc73b09b81a4d17cb3a7b4dc5cfc";
     sha256 = "0l06ahmprqshh75pkdpagb8fgnp2bwn8q8hwp1yl3laww2ghm8i5";
   };
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Configure MMC storage devices from userspace";
-    homepage = "http://git.kernel.org/cgit/linux/kernel/git/cjb/mmc-utils.git/";
+    homepage = "https://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git/";
     license = licenses.gpl2;
     maintainers = [ maintainers.dezgeg ];
     platforms = platforms.linux;
