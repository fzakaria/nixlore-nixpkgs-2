From: "Sergei Shilovsky" <sshilovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bindfs: 1.16.0 -> 1.16.1
Date: Mon, 27 Jun 2022 22:17:09 +0000
Message-ID: <179390.patch.a2e509c1db22@nixpkgs.nixlore.dev>
In-Reply-To: <179390@nixpkgs.nixlore.dev>
References: <179390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179390/commits/a2e509c1db221e8d93a2e811cc864bee97d95826
X-GitHub-Login: sshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mpartel/bindfs/blob/cbd163fb0eb328be66831e073ef9fb760482da0a/ChangeLog
---
 pkgs/tools/filesystems/bindfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
index 333157d829fb..cc4bfc917ef2 100644
--- a/pkgs/tools/filesystems/bindfs/default.nix
+++ b/pkgs/tools/filesystems/bindfs/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenv, fetchurl, fuse, pkg-config }:
 
 stdenv.mkDerivation rec {
-  version = "1.16.0";
+  version = "1.16.1";
   pname = "bindfs";
 
   src = fetchurl {
     url    = "https://bindfs.org/downloads/${pname}-${version}.tar.gz";
-    sha256 = "sha256-AuvvqqZOGwRPxcdDxYKarSHtb3FF9NsHI7zEXwhXgfY=";
+    sha256 = "sha256-Veo9KqjkjQvqI7fAsDlQz+tJI1W/2Nu4oXOh44PyKLw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
