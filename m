From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nm-tray: 0.4.3 -> 0.5.0
Date: Fri, 08 Apr 2022 14:27:29 +0000
Message-ID: <167884.patch.55cfd2ef5358@nixpkgs.nixlore.dev>
In-Reply-To: <167884@nixpkgs.nixlore.dev>
References: <167884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167884/commits/55cfd2ef53583e60e8f337a93ae1db9b1a3d7ca3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/networkmanager/tray.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/tray.nix b/pkgs/tools/networking/networkmanager/tray.nix
index ea9ff73b4e33..69b1e3023b04 100644
--- a/pkgs/tools/networking/networkmanager/tray.nix
+++ b/pkgs/tools/networking/networkmanager/tray.nix
@@ -2,13 +2,13 @@
 
 mkDerivation rec {
   pname = "nm-tray";
-  version = "0.4.3";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "palinek";
     repo = pname;
     rev = version;
-    sha256 = "08c86kd613wlvw9571q7a3lb7g6skyyasjw6h1g543rbl4jn2c2v";
+    sha256 = "sha256-JTH1cmkgdW2aRWMYPRvOAvCJz0ClCIpjUtcWcqJQGSU=";
   };
 
   postPatch = ''
