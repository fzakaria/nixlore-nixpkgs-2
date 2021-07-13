From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslinux: update patch hashes
Date: Tue, 13 Jul 2021 04:20:50 +0000
Message-ID: <130066.patch.0f95c5ff7379@nixpkgs.nixlore.dev>
In-Reply-To: <130066@nixpkgs.nixlore.dev>
References: <130066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130066/commits/0f95c5ff7379a3a939b70b1b032f1425588cdc43
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/syslinux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
index 0f69cb13fcd9..1c5a046851a7 100644
--- a/pkgs/os-specific/linux/syslinux/default.nix
+++ b/pkgs/os-specific/linux/syslinux/default.nix
@@ -25,12 +25,12 @@ stdenv.mkDerivation {
     (fetchurl {
       url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/0005-gnu-efi-version-compatibility.patch?id=821c3da473d1399d930d5b4a086e46a4179eaa45";
       name = "0005-gnu-efi-version-compatibility.patch";
-      sha256 = "1mz2idg8cwn0mvd3jixxynhkn7rhmi5fp8cc8zznh5f0ysfra446";
+      sha256 = "sha256-+aF5qCRpRRBR227a5tv0/CK98mwX1uRgTgOTMnEcMiY=";
     })
     (fetchurl {
       url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/0025-reproducible-build.patch?id=821c3da473d1399d930d5b4a086e46a4179eaa45";
       name = "0025-reproducible-build.patch";
-      sha256 = "0qk6wc6z3648828y3961pn4pi7xhd20a6fqn6z1mnj22bbvzcxls";
+      sha256 = "sha256-nZzq6dNdKJHE9n7zuYWcevRH6yqwlTFH9qhHFHM2Hh4=";
     })
     (fetchurl {
       # mbr.bin: too big (452 > 440)
