From: "GKasparov" <60962839+GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] Add more info into description
Date: Tue, 19 Oct 2021 05:14:08 +0000
Message-ID: <142171.patch.a6f9770d1754@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/a6f9770d1754bcd6d3614a381059bf65c73f3f24
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom-tryone/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom-tryone/default.nix b/pkgs/applications/window-managers/picom-tryone/default.nix
index d2001e3a4e5f..17a473f51b7b 100644
--- a/pkgs/applications/window-managers/picom-tryone/default.nix
+++ b/pkgs/applications/window-managers/picom-tryone/default.nix
@@ -100,7 +100,9 @@ stdenv.mkDerivation rec {
       servers supporting the XFIXES, DAMAGE, RENDER, and COMPOSITE
       extensions. It enables basic eye-candy effects. This fork adds
       additional features, such as additional effects, and a fork at a
-      well-defined and proper place.
+      well-defined and proper place. This tryone fork contains patches for 
+      dual_kawase blur support
+      
       The package can be installed in debug mode as:
         picom.override { withDebug = true; }
       For gdb to find the source files, you need to run gdb in the bin directory
