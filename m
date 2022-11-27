From: "Mikilio" <kilian.mio@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox-pro: 1.5.0 -> 2.0.9
Date: Sun, 27 Nov 2022 15:50:15 +0000
Message-ID: <203280.patch.e2b828dcedab@nixpkgs.nixlore.dev>
In-Reply-To: <203280@nixpkgs.nixlore.dev>
References: <203280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203280/commits/e2b828dcedabb4b96a92f6aa484dbef0d265fef9
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox/pro.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
index e8b48232ee33..cb46bdbf3287 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/pro.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
@@ -4,14 +4,14 @@ let
   mkRambox = opts: callPackage (import ./rambox.nix opts) { };
 in mkRambox rec {
   pname = "rambox-pro";
-  version = "1.5.0";
+  version = "2.0.9";
 
   desktopName = "Rambox Pro";
 
   src = {
     x86_64-linux = fetchurl {
-      url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.AppImage";
-      sha256 = "1g7lrjm8yxklqpc2mp8gy0g61wfilr15dl80r3sh6pa5b4k5spir";
+      url = "https://github.com/ramboxapp/download/releases/download/v${version}/Rambox-${version}-linux-x64.AppImage";
+      hash = "sha256-o2ydZodmMAYeU0IiczKNlzY2hgTJbzyJWO/cZSTfAuM=";
     };
   }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
 
