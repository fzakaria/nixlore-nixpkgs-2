From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] virtualgl: update meta.license
Date: Sun, 06 Mar 2022 23:21:57 +0000
Message-ID: <163077.patch.72206b18819d@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/72206b18819d16e3ee86da371a7e50db01dfca3b
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wxWindows` is a legacy license identifier ;
use `LGPL-2.0-or-later` WITH `WxWindows-exception-3.1` instead.
---
 pkgs/tools/X11/virtualgl/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
index 5974b2bd3d56..846567a9c8ca 100644
--- a/pkgs/tools/X11/virtualgl/lib.nix
+++ b/pkgs/tools/X11/virtualgl/lib.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "http://www.virtualgl.org/";
     description = "X11 GL rendering in a remote computer with full 3D hw acceleration";
-    license = licenses.wxWindows;
+    license = with licenses; [ lgpl2Plus /* WITH */ wx-exception ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ abbradar ];
   };
