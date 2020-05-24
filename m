From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/36] fix build inputs
Date: Sun, 24 May 2020 10:51:58 +0000
Message-ID: <88767.patch.a7f30758d116@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/a7f30758d116038a1d049eb3ab2752664dae90bf
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/squeekboard/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index 535fbd41a8ce..e5fc8b46cc4d 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -50,7 +50,6 @@ rustPlatform.buildRustPackage rec {
     glib.dev
     gtk3.dev
     wayland
-    gnome3.gnome-desktop
     makeWrapper
   ];
 
