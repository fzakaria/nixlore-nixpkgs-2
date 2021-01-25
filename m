From: "Patrykf03" <hamachi0912@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8192eu: 4.4.1.20200620 -> unstable-2021-01-11
Date: Mon, 25 Jan 2021 15:48:31 +0000
Message-ID: <110786.patch.5afcfd1aa17a@nixpkgs.nixlore.dev>
In-Reply-To: <110786@nixpkgs.nixlore.dev>
References: <110786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110786/commits/5afcfd1aa17adf74bf48366bc87f214807e6e3f4
X-GitHub-Login: patrykf03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8192eu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8192eu/default.nix b/pkgs/os-specific/linux/rtl8192eu/default.nix
index d921eb71b0ee..bcc5e00852d7 100644
--- a/pkgs/os-specific/linux/rtl8192eu/default.nix
+++ b/pkgs/os-specific/linux/rtl8192eu/default.nix
@@ -6,13 +6,13 @@ let modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wi
 
 in stdenv.mkDerivation rec {
   name = "rtl8192eu-${kernel.version}-${version}";
-  version = "4.4.1.20200620";
+  version = "unstable-2021-01-11";
 
   src = fetchFromGitHub {
     owner = "Mange";
     repo = "rtl8192eu-linux-driver";
-    rev = "925ac2be34dd608a7ca42daebf9713f0c1bcec74";
-    sha256 = "159vg0scq47wnn600karpgzx3naaiyl1rg8608c8d28nhm62gvjz";
+    rev = "faf68bbf82623335e7997a473f9222751e275927";
+    sha256 = "1rz1j1yy66nwbxqsd7v9albhfjal210g8xis4vqmjk96zk0fz86r";
   };
 
   hardeningDisable = [ "pic" ];
