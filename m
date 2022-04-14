From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools.defaultFhsEnvArgs: Drop GConf
Date: Thu, 14 Apr 2022 21:32:32 +0000
Message-ID: <168713.patch.fba8a1de003d@nixpkgs.nixlore.dev>
In-Reply-To: <168713@nixpkgs.nixlore.dev>
References: <168713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168713/commits/fba8a1de003db2e403d3c1d26069e87921777c0f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been deprecated and unmaintained for years. And it would not work without the daemon anyway.
---
 pkgs/build-support/appimage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 0bee6ce065ad..f7c637b9bcaf 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -106,7 +106,6 @@ rec {
       xorg.libXi
       xorg.libSM
       xorg.libICE
-      gnome2.GConf
       freetype
       (curl.override { gnutlsSupport = true; opensslSupport = false; })
       nspr
