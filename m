From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-horizon-client: enable audio redirection
Date: Tue, 23 Nov 2021 22:00:34 +0000
Message-ID: <147193.patch.ce9ab7364ed9@nixpkgs.nixlore.dev>
In-Reply-To: <147193@nixpkgs.nixlore.dev>
References: <147193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147193/commits/ce9ab7364ed9baa7dec58a0537f0a77a822c6898
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/vmware-horizon-client/default.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index 033386afd1ff..c745abe6d91d 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -16,9 +16,11 @@
 , harfbuzz
 , liberation_ttf
 , libjpeg
+, libpulseaudio
 , libtiff
 , libudev0-shim
 , libuuid
+, libv4l
 , libX11
 , libXcursor
 , libXext
@@ -99,9 +101,11 @@ let
       harfbuzz
       liberation_ttf
       libjpeg
+      libpulseaudio
       libtiff
       libudev0-shim
       libuuid
+      libv4l
       libX11
       libXcursor
       libXext
