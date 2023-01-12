From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] regenerate hashes
Date: Thu, 12 Jan 2023 19:47:38 +0000
Message-ID: <210416.patch.1e8310bb5ec2@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/1e8310bb5ec2eb71de8b9a7a39fbbab18402865e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix | 2 +-
 .../linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix
index d67669c93b33..510caad0efce 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-1.4.0.nix
@@ -1,5 +1,5 @@
 rec {
-  BASEDIR="$NIX_BUILD_TOP";
+  BASEDIR = ".";
 BINUTILS_URL = "https://ftp.gnu.org/gnu/binutils/binutils-${BINUTILS_VER}.tar.bz2";
 DL_DIR = "${TOOLCHAIN_DIR}/dl";
 GMP_URL = "https://ftp.gnu.org/gnu/gmp/gmp-${GMP_VER}.tar.bz2";
diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix
index 4234f91ef978..91bd7a0f2c3e 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix
@@ -1,5 +1,5 @@
 rec {
-  BASEDIR="$NIX_BUILD_TOP";
+  BASEDIR = ".";
 BINUTILS_URL = "https://ftp.gnu.org/gnu/binutils/binutils-${BINUTILS_VER}.tar.bz2";
 DL_DIR = "${TOOLCHAIN_DIR}/dl";
 GMP_SUM = "f51c99cb114deb21a60075ffb494c1a210eb9d7cb729ed042ddb7de9534451ea";
