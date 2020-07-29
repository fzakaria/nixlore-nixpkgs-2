From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firmwareLinuxNonFree: 2020-06-19 -> 2020-07-21
Date: Wed, 29 Jul 2020 04:49:39 +0000
Message-ID: <94133.patch.f982e8a7271b@nixpkgs.nixlore.dev>
In-Reply-To: <94133@nixpkgs.nixlore.dev>
References: <94133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94133/commits/f982e8a7271baf09f7cdbf2a725f8e52b48bd974
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/firmware-linux-nonfree/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
index 67ebca014879..f8bc2aca4bf9 100644
--- a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
+++ b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "firmware-linux-nonfree";
-  version = "2020-06-19";
+  version = "2020-07-21";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
     rev = lib.replaceStrings ["-"] [""] version;
-    sha256 = "1v8nxz83547skyc37vynksfc5bskf5dd7b8kj5vwn5hyyx76a1yc";
+    sha256 = "1cdwnmg5p0ph5fvfnb04agbymmh094jlw9vxmbr5m2xhsw2vshdn";
   };
 
   installFlags = [ "DESTDIR=$(out)" ];
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   outputHashMode = "recursive";
   outputHashAlgo = "sha256";
-  outputHash = "1cnl2f5s42pybxmlpzqhjwpx33fy3na6xwnfxdk8sv7s6nzkwbiv";
+  outputHash = "03yy3mmlfnc3gksn1h0wbqzaan8irph1rsplb3pipwlmnxchvwr3";
 
   meta = with stdenv.lib; {
     description = "Binary firmware collection packaged by kernel.org";
