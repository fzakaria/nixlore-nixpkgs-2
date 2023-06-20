From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flatpak-kcm: add dependency
Date: Tue, 20 Jun 2023 16:08:01 +0000
Message-ID: <238784.patch.ffe85a9b3ec9@nixpkgs.nixlore.dev>
In-Reply-To: <238784@nixpkgs.nixlore.dev>
References: <238784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238784/commits/ffe85a9b3ec91066b9740cd1639558065cefcd5e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/flatpak-kcm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/plasma-5/flatpak-kcm.nix b/pkgs/desktops/plasma-5/flatpak-kcm.nix
index 406a0c9c920c..0a94b085232f 100644
--- a/pkgs/desktops/plasma-5/flatpak-kcm.nix
+++ b/pkgs/desktops/plasma-5/flatpak-kcm.nix
@@ -4,6 +4,7 @@
 , kcmutils
 , kconfig
 , kdeclarative
+, kitemmodels
 }:
 
 mkDerivation {
@@ -14,5 +15,6 @@ mkDerivation {
     kcmutils
     kconfig
     kdeclarative
+    kitemmodels
   ];
 }
