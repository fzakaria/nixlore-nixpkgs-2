From: "deinferno" <14363193+deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-workstation: remove shipped fonts.conf
Date: Sat, 11 Jun 2022 13:18:00 +0000
Message-ID: <177286.patch.5f46ce46b3a5@nixpkgs.nixlore.dev>
In-Reply-To: <177286@nixpkgs.nixlore.dev>
References: <177286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177286/commits/5f46ce46b3a56485947f06541c048ad596c2885b
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/vmware-workstation/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
index 58cd4092a95d..afab99512f9e 100755
--- a/pkgs/applications/virtualization/vmware-workstation/default.nix
+++ b/pkgs/applications/virtualization/vmware-workstation/default.nix
@@ -158,6 +158,8 @@ stdenv.mkDerivation rec {
     cp -r $unpacked/sbin/* $out/bin/
 
     cp -r $unpacked/lib/libconf $out/lib/vmware/
+    rm $out/lib/vmware/libconf/etc/fonts/fonts.conf
+
     cp -r $unpacked/lib/bin $out/lib/vmware/
     cp -r $unpacked/lib/lib $out/lib/vmware/
     cp -r $unpacked/lib/scripts $out/lib/vmware/
