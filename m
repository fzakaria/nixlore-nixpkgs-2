From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mlterm: support all platforms
Date: Mon, 10 Apr 2023 07:43:13 +0000
Message-ID: <225548.patch.8655687b5bec@nixpkgs.nixlore.dev>
In-Reply-To: <225548@nixpkgs.nixlore.dev>
References: <225548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225548/commits/8655687b5becc369d24f141e657b56cd93badd2c
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This app can run on pretty much anything. Windows, BSDs, Solaris, Android,
Haiku; you name it.
---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 6045a6da2b28..af2d9d8fd9d7 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -120,6 +120,6 @@ stdenv.mkDerivation rec {
     homepage = "https://mlterm.sourceforge.net/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ vrthra ramkromberg atemu ];
-    platforms = with platforms; linux ++ darwin;
+    platforms = platforms.all;
   };
 }
