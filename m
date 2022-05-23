From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.gcadapter-oc-kmod: 1.4 -> unstable-2021-12-11
Date: Mon, 23 May 2022 14:00:01 +0000
Message-ID: <174121.patch.a8a027909ab1@nixpkgs.nixlore.dev>
In-Reply-To: <174121@nixpkgs.nixlore.dev>
References: <174121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174121/commits/a8a027909ab159011a3835f085971a727f2f228d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with Linux 5.18.
---
 pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
index bcea220cc96e..1f0265207dfb 100644
--- a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
+++ b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
@@ -8,13 +8,13 @@ let
   kerneldir = "lib/modules/${kernel.modDirVersion}";
 in stdenv.mkDerivation rec {
   pname = "gcadapter-oc-kmod";
-  version = "1.4";
+  version = "unstable-2021-12-11";
 
   src = fetchFromGitHub {
     owner = "HannesMann";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "1nqhj3vqq9rnj37cnm2c4867mnxkr8di3i036shcz44h9qmy9d40";
+    rev = "d4ddf15deb74c51dbdfc814d481ef127c371f444";
+    sha256 = "sha256-bHA1611rcO8/d48b1CHsiurEt3/n+5WErtHXAU7Eh1o=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
