From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: drop redundant '# #' comment
Date: Thu, 01 Dec 2022 08:45:08 +0000
Message-ID: <203889.patch.2875fd523fb6@nixpkgs.nixlore.dev>
In-Reply-To: <203889@nixpkgs.nixlore.dev>
References: <203889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203889/commits/2875fd523fb6297ad6899e57a604d1396ac929ff
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/xterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/xterm/default.nix b/pkgs/applications/terminal-emulators/xterm/default.nix
index 581b7384463a..24a698ba8035 100644
--- a/pkgs/applications/terminal-emulators/xterm/default.nix
+++ b/pkgs/applications/terminal-emulators/xterm/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
       # No nicer place to find latest release.
       url = "https://github.com/ThomasDickey/xterm-snapshots.git";
       rev-prefix = "xterm-";
-      # # Tags that end in letters are unstable
+      # Tags that end in letters are unstable
       ignoredVersions = "[a-z]$";
     };
   };
