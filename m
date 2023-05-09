From: "xapkohheh" <xapkohheh@something.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] houdini: exposed more executables
Date: Tue, 09 May 2023 08:29:53 +0000
Message-ID: <230832.patch.f03311c61572@nixpkgs.nixlore.dev>
In-Reply-To: <230832@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832/commits/f03311c6157211f881b5dde1650d1797ba084488
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

houdini provides additional tools that might be useful
---
 pkgs/applications/misc/houdini/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
index 890a78b5d3ea..433e90572024 100644
--- a/pkgs/applications/misc/houdini/default.nix
+++ b/pkgs/applications/misc/houdini/default.nix
@@ -64,8 +64,13 @@ buildFHSEnv rec {
 
   extraInstallCommands = let
     executables = [
-      "bin/houdini"
-      "bin/hkey"
+      "bin/houdini"  # houdini flavours
+      "bin/houdinicore"
+      "bin/houdinifx"
+      "bin/hgpuinfo"  # houdini ocl config tool
+      "bin/hotl"  # hda/otl manipulation tool
+      "bin/hython"  # hython
+      "bin/hkey"  # license administration
       "houdini/sbin/sesinetd"
     ];
   in ''
