From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firmware-manager: remove unused arguments
Date: Tue, 09 May 2023 23:28:14 +0000
Message-ID: <230972.patch.fbb902a1c75d@nixpkgs.nixlore.dev>
In-Reply-To: <230972@nixpkgs.nixlore.dev>
References: <230972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230972/commits/fbb902a1c75dcf280fc06bb05de25d22f3194814
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/firmware-manager/default.nix            | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/firmware-manager/default.nix b/pkgs/os-specific/linux/firmware/firmware-manager/default.nix
index 01fcc23df47c..bb7033e87744 100644
--- a/pkgs/os-specific/linux/firmware/firmware-manager/default.nix
+++ b/pkgs/os-specific/linux/firmware/firmware-manager/default.nix
@@ -2,16 +2,9 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
-, xz
 , pkg-config
 , openssl
-, dbus
-, glib
 , udev
-, cairo
-, pango
-, atk
-, gdk-pixbuf
 , gtk3
 , wrapGAppsHook
 }:
