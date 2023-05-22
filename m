From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: use electron-24 which is not EOL
Date: Mon, 22 May 2023 22:40:50 +0000
Message-ID: <233513.patch.c1fdaf329c56@nixpkgs.nixlore.dev>
In-Reply-To: <233513@nixpkgs.nixlore.dev>
References: <233513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233513/commits/c1fdaf329c56109fcbd3a6606c2a9339f664ff67
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 990899a387fc61610859fb58bc51b6832bba8b57)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0654d174f54d..5fd9db3a1677 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31114,7 +31114,7 @@ with pkgs;
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix {};
 
   obsidian = callPackage ../applications/misc/obsidian {
-    electron = electron_21;
+    electron = electron_24;
   };
 
   octoprint = callPackage ../applications/misc/octoprint { };
