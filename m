From: "Markus Partheymueller" <markus.partheymueller@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Avoid unnecessary list separation
Date: Sat, 31 Jul 2021 14:35:25 +0000
Message-ID: <132223.patch.dd162b06118a@nixpkgs.nixlore.dev>
In-Reply-To: <132223@nixpkgs.nixlore.dev>
References: <132223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132223/commits/dd162b06118a9fb2891d52767cec92a738894e87
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/virtualization/virtualbox/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index d406bd457afe..31f485768031 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -104,7 +104,6 @@ in stdenv.mkDerivation {
     })
   ++ [
     ./qtx11extras.patch
-  ] ++ [
     # Temporary workaround for broken build
     # https://www.virtualbox.org/pipermail/vbox-dev/2021-July/015670.html
     ./fix-configure-pkgconfig-qt.patch
