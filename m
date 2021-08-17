From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsftpd: 3.0.3 -> 3.0.5
Date: Tue, 17 Aug 2021 21:02:59 +0000
Message-ID: <134543.patch.3e4fd842e638@nixpkgs.nixlore.dev>
In-Reply-To: <134543@nixpkgs.nixlore.dev>
References: <134543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134543/commits/3e4fd842e638b147cfef4659aaed39a27e8bde5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ftp/vsftpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/ftp/vsftpd/default.nix b/pkgs/servers/ftp/vsftpd/default.nix
index d78c7ca18d19..3aad0460b3fe 100644
--- a/pkgs/servers/ftp/vsftpd/default.nix
+++ b/pkgs/servers/ftp/vsftpd/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vsftpd";
-  version = "3.0.3";
+  version = "3.0.5";
 
   src = fetchurl {
     url = "https://security.appspot.com/downloads/vsftpd-${version}.tar.gz";
-    sha256 = "1xsyjn68k3fgm2incpb3lz2nikffl9by2safp994i272wvv2nkcx";
+    sha256 = "sha256-JrYCrkVLC6bZnvRKCba54N+n9nIoEGc23x8njHC8kdM=";
   };
 
   buildInputs = [ libcap openssl pam ];
