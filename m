From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sommelier: 104.0 -> 112.0
Date: Sun, 09 Apr 2023 12:53:32 +0000
Message-ID: <225418.patch.a397cd5ee33c@nixpkgs.nixlore.dev>
In-Reply-To: <225418@nixpkgs.nixlore.dev>
References: <225418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225418/commits/a397cd5ee33c4dbe30cfa07ca7c21d6796c4aa08
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sommelier/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/sommelier/default.nix b/pkgs/applications/window-managers/sommelier/default.nix
index 4df306eec9c0..0f19a9fe86e2 100644
--- a/pkgs/applications/window-managers/sommelier/default.nix
+++ b/pkgs/applications/window-managers/sommelier/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation {
   pname = "sommelier";
-  version = "104.0";
+  version = "112.0";
 
   src = fetchzip rec {
     url = "https://chromium.googlesource.com/chromiumos/platform2/+archive/${passthru.rev}/vm_tools/sommelier.tar.gz";
-    passthru.rev = "af5434fd9903936a534e1316cbd22361e67949ec";
+    passthru.rev = "72325ef016c465c332896c86f01f0eec6616d31b";
     stripRoot = false;
-    sha256 = "LungQqHQorHIKpye2SDBLuMHPt45C1cPYcs9o5Hc3cw=";
+    sha256 = "aSyl1tcPUf+xt/Gy/WwjE+wsth+lih76se2EKWD4+cM=";
   };
 
   nativeBuildInputs = [ meson ninja pkg-config wayland-scanner ];
