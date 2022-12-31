From: "Thomas Woolford" <twoolie@blackhats.net.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kinfocenter requires aha to display firmware security info
Date: Sat, 31 Dec 2022 04:29:35 +0000
Message-ID: <208452.patch.ad8579fccaaa@nixpkgs.nixlore.dev>
In-Reply-To: <208452@nixpkgs.nixlore.dev>
References: <208452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208452/commits/ad8579fccaaa48978abdfda0654a252c96630dc0
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kinfocenter.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/plasma-5/kinfocenter.nix b/pkgs/desktops/plasma-5/kinfocenter.nix
index c63d22858a55..cbab5f07dd4c 100644
--- a/pkgs/desktops/plasma-5/kinfocenter.nix
+++ b/pkgs/desktops/plasma-5/kinfocenter.nix
@@ -24,6 +24,7 @@
 , libraw1394
 , libGLU
 , pciutils
+, aha
 }:
 
 mkDerivation {
@@ -52,6 +53,7 @@ mkDerivation {
     libraw1394
     libGLU
     pciutils
+    aha
   ];
   preFixup = ''
     # fix wrong symlink of infocenter pointing to a 'systemsettings5' binary in
