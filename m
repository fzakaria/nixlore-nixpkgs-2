From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libmbim: update license to gpl2Plus
Date: Mon, 02 Aug 2021 19:33:40 +0000
Message-ID: <132447.patch.e59d302e2548@nixpkgs.nixlore.dev>
In-Reply-To: <132447@nixpkgs.nixlore.dev>
References: <132447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132447/commits/e59d302e25484fabdea8464f47a634233e248573
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per
https://gitlab.freedesktop.org/mobile-broadband/libmbim/-/blob/master/meson.build#L7.
---
 pkgs/development/libraries/libmbim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
index cfd4b4743cda..83950e982583 100644
--- a/pkgs/development/libraries/libmbim/default.nix
+++ b/pkgs/development/libraries/libmbim/default.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.freedesktop.org/wiki/Software/libmbim/";
     description = "Library for talking to WWAN modems and devices which speak the Mobile Interface Broadband Model (MBIM) protocol";
     platforms = platforms.linux;
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
   };
 }
