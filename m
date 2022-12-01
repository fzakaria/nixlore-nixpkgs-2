From: "Georg Haas" <hax404foogit@hax404.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tayga: correct license to GPL2+
Date: Thu, 01 Dec 2022 20:20:38 +0000
Message-ID: <203992.patch.986428244b04@nixpkgs.nixlore.dev>
In-Reply-To: <203992@nixpkgs.nixlore.dev>
References: <203992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203992/commits/986428244b048c78451847f6860f1977fc4acbf2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The head of tayga.c says „This program is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 of the License, or (at your option) any later version.“

(cherry picked from commit 3e534cfde55bfd5a2e1348d25bd27bfe9c615746)
---
 pkgs/tools/networking/tayga/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tayga/default.nix b/pkgs/tools/networking/tayga/default.nix
index 651f9ad55457..ef393f5bb152 100644
--- a/pkgs/tools/networking/tayga/default.nix
+++ b/pkgs/tools/networking/tayga/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
       for networks where dedicated NAT64 hardware would be overkill.
     '';
     homepage = "http://www.litech.org/tayga";
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ _0x4A6F ];
     platforms = platforms.linux;
   };
