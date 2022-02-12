From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencbm: add meta.homepage
Date: Sat, 12 Feb 2022 22:07:52 +0000
Message-ID: <159672.patch.9f3ec2595603@nixpkgs.nixlore.dev>
In-Reply-To: <159672@nixpkgs.nixlore.dev>
References: <159672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159672/commits/9f3ec2595603a1c2d03c342027d4bb3eb1c77635
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and use SPDX 3.0 license identifier
---
 pkgs/tools/misc/opencbm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/opencbm/default.nix b/pkgs/tools/misc/opencbm/default.nix
index a53c2736bd94..434b3d421de2 100644
--- a/pkgs/tools/misc/opencbm/default.nix
+++ b/pkgs/tools/misc/opencbm/default.nix
@@ -45,7 +45,8 @@ stdenv.mkDerivation rec {
       disk copier included. Successor of cbm4linux. Also supports the XU1541
       and the XUM1541 devices (a.k.a. "ZoomFloppy").
     '';
-    license = licenses.gpl2;
+    homepage = "https://spiro.trikaliotis.net/opencbm";
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = [ maintainers.sander ];
   };
