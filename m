From: "GKasparov" <60962839+GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] Remove Line 105 trailing whitespace
Date: Tue, 19 Oct 2021 05:14:11 +0000
Message-ID: <142171.patch.a779002f00fd@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/a779002f00fdb56b7fc38c70f1bb09cb6cb123af
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom-tryone/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom-tryone/default.nix b/pkgs/applications/window-managers/picom-tryone/default.nix
index ca20a4d723ee..12fda757e3b9 100644
--- a/pkgs/applications/window-managers/picom-tryone/default.nix
+++ b/pkgs/applications/window-managers/picom-tryone/default.nix
@@ -102,7 +102,6 @@ stdenv.mkDerivation rec {
       additional features, such as additional effects, and a fork at a
       well-defined and proper place. This tryone fork contains patches for
       dual_kawase blur support
-      
       The package can be installed in debug mode as:
         picom.override { withDebug = true; }
       For gdb to find the source files, you need to run gdb in the bin directory
