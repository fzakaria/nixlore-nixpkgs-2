From: "vldn-dev" <sven.vdv90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
Date: Sun, 21 Jun 2020 17:31:22 +0000
Message-ID: <91244.patch.d7f9dbfa5197@nixpkgs.nixlore.dev>
In-Reply-To: <91244@nixpkgs.nixlore.dev>
References: <91244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91244/commits/d7f9dbfa5197e4784e8522b401117c0ab0c29369
X-GitHub-Login: nullscm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: symphorien <symphorien@users.noreply.github.com>
---
 pkgs/applications/window-managers/i3/i3ipc-autotiling.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix b/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
index 34b9fa7b03f0..c0ec60dd1434 100755
--- a/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
+++ b/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
@@ -15,7 +15,8 @@ python3Packages.buildPythonApplication rec {
    doCheck = false;
    installPhase = ''
     mkdir -p "$out/bin"
-    cp autotiling.py "$out/bin/autotiling"'';
+    cp autotiling.py "$out/bin/autotiling"
+  '';
    postInstall = ''
     makeWrapper ${python3Packages.python.interpreter} $out/bin/${pname}-python-interpreter
     '';
