From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 5.15-rc6 -> 5.17-rc3
Date: Wed, 02 Feb 2022 10:24:54 +0000
Message-ID: <157831.patch.0a535eed39fe@nixpkgs.nixlore.dev>
In-Reply-To: <157831@nixpkgs.nixlore.dev>
References: <157831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157831/commits/0a535eed39fe088c724fb2cc02650b1efe52dc5f
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-testing.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing.nix b/pkgs/os-specific/linux/kernel/linux-testing.nix
index 0754ff335bae..de7876963e61 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing.nix
@@ -3,7 +3,7 @@
 with lib;
 
 buildLinux (args // rec {
-  version = "5.15-rc6";
+  version = "5.17-rc3";
   extraMeta.branch = lib.versions.majorMinor version;
 
   # modDirVersion needs to be x.y.z, will always add .0
@@ -11,7 +11,7 @@ buildLinux (args // rec {
 
   src = fetchurl {
     url = "https://git.kernel.org/torvalds/t/linux-${version}.tar.gz";
-    sha256 = "1lp3jqwsbd97k3bx4crs8rc2wssyaf0v8x4kl4zv7g7ww2kkg2ii";
+    sha256 = "Ibe32H2rd33A4n3pm9FneXt3S+CLWU84SDnlT9Yswhc=";
   };
 
   # Should the testing kernels ever be built on Hydra?
