From: "Lampros Pitsillos" <hauahx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nwg-displays: sorted dependencies alphabetically
Date: Fri, 18 Aug 2023 08:26:47 +0000
Message-ID: <249909.patch.aeb2939227a7@nixpkgs.nixlore.dev>
In-Reply-To: <249909@nixpkgs.nixlore.dev>
References: <249909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249909/commits/aeb2939227a77aa3be4cd3fb457b954ee57a658c
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nwg-displays/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
index d48bc676f06b..480bb932c5ad 100644
--- a/pkgs/applications/misc/nwg-displays/default.nix
+++ b/pkgs/applications/misc/nwg-displays/default.nix
@@ -32,7 +32,6 @@ python310Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = [
-    wlr-randr
     atk
     gdk-pixbuf
     gtk-layer-shell
@@ -40,6 +39,7 @@ python310Packages.buildPythonApplication rec {
     python310Packages.gst-python
     python310Packages.i3ipc
     python310Packages.pygobject3
+    wlr-randr
   ];
 
   dontWrapGApps = true;
