From: "Vermium Sifell" <vermium@zyner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Mon, 19 Jun 2023 05:20:25 +0000
Message-ID: <238516.patch.84ab2aa28220@nixpkgs.nixlore.dev>
In-Reply-To: <238516@nixpkgs.nixlore.dev>
References: <238516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238516/commits/84ab2aa2822082dbdd9b2603337fc42adb5aa233
X-GitHub-Login: vermium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/awesome/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index b19f17275ad6..e8b15d058180 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -19,13 +19,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "awesome";
-  version = "4.3";
 
   src = fetchFromGitHub {
     owner = "awesomewm";
     repo = "awesome";
-    rev = "v${version}";
-    sha256 = "1i7ajmgbsax4lzpgnmkyv35x8vxqi0j84a14k6zys4blx94m9yjf";
+    rev = "master";
   };
 
   patches = [
