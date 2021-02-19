From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/34] iso-flags: remove unused input
Date: Fri, 19 Feb 2021 09:39:09 +0000
Message-ID: <113674.patch.c6c8b5fb535c@nixpkgs.nixlore.dev>
In-Reply-To: <113674@nixpkgs.nixlore.dev>
References: <113674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113674/commits/c6c8b5fb535cfdfe731e796496dda89fe90f0f9e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/iso-flags/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/data/icons/iso-flags/default.nix b/pkgs/data/icons/iso-flags/default.nix
index 4252853b898c..57cc1752f187 100644
--- a/pkgs/data/icons/iso-flags/default.nix
+++ b/pkgs/data/icons/iso-flags/default.nix
@@ -1,9 +1,7 @@
 { lib, stdenv
 , fetchFromGitHub
 , perl
-, perlPackages
 , inkscape
-, pngcrush
 , librsvg
 , targets ? [ "all" ]
 }:
