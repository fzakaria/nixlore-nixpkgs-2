From: "Markus Mayr" <markus.mayr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rapid-photo-downloader: 0.9.18 -> 0.9.34
Date: Thu, 05 Jan 2023 12:26:41 +0000
Message-ID: <209154.patch.589956a7d0ab@nixpkgs.nixlore.dev>
In-Reply-To: <209154@nixpkgs.nixlore.dev>
References: <209154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209154/commits/589956a7d0abed687da5f9519951860af0eaf329
X-GitHub-Login: marmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/rapid-photo-downloader/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
index 5ddc7504f3c4..a9c2ae541c90 100644
--- a/pkgs/applications/graphics/rapid-photo-downloader/default.nix
+++ b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
@@ -6,11 +6,11 @@
 
 mkDerivationWith python3Packages.buildPythonApplication rec {
   pname = "rapid-photo-downloader";
-  version = "0.9.18";
+  version = "0.9.34";
 
   src = fetchurl {
     url = "https://launchpad.net/rapid/pyqt/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "15p7sssg6vmqbm5xnc4j5dr89d7gl7y5qyq44a240yl5aqkjnybw";
+    sha256 = "JFWshKilHtkVAO2q0a+1D3rf8qQ39BBTYKwWMR77J54=";
   };
 
   # Disable version check and fix install tests
@@ -55,11 +55,14 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     psutil
     pyxdg
     arrow
+    babel
     python-dateutil
     easygui
     colour
+    packaging
     pymediainfo
     sortedcontainers
+    show-in-file-manager
     rawkit
     requests
     colorlog
