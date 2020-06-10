From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_microcodeIntel:_20200508_=E2=86=92_20200520?=
Date: Wed, 10 Jun 2020 02:09:13 +0000
Message-ID: <90007.patch.1763fe3fbd03@nixpkgs.nixlore.dev>
In-Reply-To: <90007@nixpkgs.nixlore.dev>
References: <90007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90007/commits/1763fe3fbd031ee9cf15399e865dbf5cc75fbf1f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f49defc85ff02204d986594a8faf7690dcb737f2)
---
 pkgs/os-specific/linux/microcode/intel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
index f771ea3a6f82..63941d7ddc44 100644
--- a/pkgs/os-specific/linux/microcode/intel.nix
+++ b/pkgs/os-specific/linux/microcode/intel.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "microcode-intel";
-  version = "20200508";
+  version = "20200520";
 
   src = fetchFromGitHub {
     owner = "intel";
