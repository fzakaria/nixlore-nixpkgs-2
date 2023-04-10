From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mlterm: remove vrthra from maintainers
Date: Mon, 10 Apr 2023 07:43:15 +0000
Message-ID: <225548.patch.f5ee73c1b761@nixpkgs.nixlore.dev>
In-Reply-To: <225548@nixpkgs.nixlore.dev>
References: <225548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225548/commits/f5ee73c1b7615017a6d6033dc898d6b4ed8cfd2a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index c3ee29545535..cc26d4eea295 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     description = "Multi Lingual TERMinal emulator";
     homepage = "https://mlterm.sourceforge.net/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ vrthra ramkromberg atemu ];
+    maintainers = with maintainers; [ ramkromberg atemu ];
     platforms = platforms.all;
   };
 }
