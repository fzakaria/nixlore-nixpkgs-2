From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/78] kile-wl: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:46 +0000
Message-ID: <166371.patch.a9aeed4c1d99@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/a9aeed4c1d99a7f5f3b5c3f3876bf7e086d12b0d
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kile-wl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/kile-wl/default.nix b/pkgs/applications/misc/kile-wl/default.nix
index 0da4889ebdf3..6b973d9c9149 100644
--- a/pkgs/applications/misc/kile-wl/default.nix
+++ b/pkgs/applications/misc/kile-wl/default.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
     description = "A tiling layout generator for river";
     homepage = "https://gitlab.com/snakedye/kile";
     license = licenses.mit;
-    platforms = platforms.linux; # It's meant for river, a wayland compositor
+    platforms = platforms.unix; # It's meant for river, a wayland compositor
     maintainers = with maintainers; [ fortuneteller2k ];
     mainProgram = "kile";
   };
