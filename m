From: "Auguste Baum" <auguste.apple@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status: set `meta.mainProgram`
Date: Fri, 29 Sep 2023 19:16:03 +0000
Message-ID: <258088.patch.4cb52f9cdcf2@nixpkgs.nixlore.dev>
In-Reply-To: <258088@nixpkgs.nixlore.dev>
References: <258088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258088/commits/4cb52f9cdcf266aa71a1814eb9ea246df98923be
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/status.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/i3/status.nix b/pkgs/applications/window-managers/i3/status.nix
index 40666b2d2057..6c376fab2d4b 100644
--- a/pkgs/applications/window-managers/i3/status.nix
+++ b/pkgs/applications/window-managers/i3/status.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
+    mainProgram = "i3status";
   };
 
 }
