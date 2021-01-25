From: "Patryk" <61631089+patrykf03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtl8192: change version to maintain consistency
Date: Mon, 25 Jan 2021 15:48:32 +0000
Message-ID: <110786.patch.95decf5db76d@nixpkgs.nixlore.dev>
In-Reply-To: <110786@nixpkgs.nixlore.dev>
References: <110786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110786/commits/95decf5db76d7a41b7341208ce3752bcac155b66
X-GitHub-Login: patrykf03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8192eu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8192eu/default.nix b/pkgs/os-specific/linux/rtl8192eu/default.nix
index bcc5e00852d7..86e64b368000 100644
--- a/pkgs/os-specific/linux/rtl8192eu/default.nix
+++ b/pkgs/os-specific/linux/rtl8192eu/default.nix
@@ -6,7 +6,7 @@ let modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wi
 
 in stdenv.mkDerivation rec {
   name = "rtl8192eu-${kernel.version}-${version}";
-  version = "unstable-2021-01-11";
+  version = "4.4.1.20210111";
 
   src = fetchFromGitHub {
     owner = "Mange";
