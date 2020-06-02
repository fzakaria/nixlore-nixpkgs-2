From: "Rovanion Luckey" <rovanion.luckey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcm: 202003 -> 202005
Date: Tue, 02 Jun 2020 15:20:01 +0000
Message-ID: <89366.patch.317d58e7d809@nixpkgs.nixlore.dev>
In-Reply-To: <89366@nixpkgs.nixlore.dev>
References: <89366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89366/commits/317d58e7d8092a228f751bf3fb3cadc78b1d3f9e
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pcm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/pcm/default.nix b/pkgs/os-specific/linux/pcm/default.nix
index cc5c2efd46e6..f8f0d165d74b 100644
--- a/pkgs/os-specific/linux/pcm/default.nix
+++ b/pkgs/os-specific/linux/pcm/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  version = "202003";
+  version = "202005";
   pname = "pcm";
 
   src = fetchFromGitHub {
     owner = "opcm";
     repo = "pcm";
     rev = version;
-    sha256 = "1f83dhzrzgcyv5j5xxibvywvpg8sgf1g72f5x40cdb4149nwbfra";
+    sha256 = "10dyjgbxb263i64p4zfvy6xjb2hp7wg2k6ygsr8ikjawllxp8m01";
   };
 
   installPhase = ''
