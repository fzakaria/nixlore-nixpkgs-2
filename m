From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen: add enable-rxvt_osc
Date: Thu, 01 Sep 2022 16:36:10 +0000
Message-ID: <189304.patch.14a22ed0b1d4@nixpkgs.nixlore.dev>
In-Reply-To: <189304@nixpkgs.nixlore.dev>
References: <189304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189304/commits/14a22ed0b1d45747caffb708faa031fe708f1491
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to match arch configure options https://github.com/archlinux/svntogit-community/blob/ba9c439ee266a385bc5fa7ca05b52d34de08bb85/trunk/PKGBUILD#L37-L47

and aports and void
---
 pkgs/tools/misc/screen/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index 884d5317cb8c..b5b3f2b189b6 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
     "--enable-pam"
     "--with-sys-screenrc=/etc/screenrc"
     "--enable-colors256"
+    "--enable-rxvt_osc"
   ];
 
   nativeBuildInputs = [
