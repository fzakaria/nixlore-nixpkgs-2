From: "GKasparov" <60962839+GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] Update default.nix
Date: Tue, 19 Oct 2021 05:14:10 +0000
Message-ID: <142171.patch.81b4269013c8@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/81b4269013c86b796638846c466aaae426853148
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom-tryone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom-tryone/default.nix b/pkgs/applications/window-managers/picom-tryone/default.nix
index 17a473f51b7b..ca20a4d723ee 100644
--- a/pkgs/applications/window-managers/picom-tryone/default.nix
+++ b/pkgs/applications/window-managers/picom-tryone/default.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
       servers supporting the XFIXES, DAMAGE, RENDER, and COMPOSITE
       extensions. It enables basic eye-candy effects. This fork adds
       additional features, such as additional effects, and a fork at a
-      well-defined and proper place. This tryone fork contains patches for 
+      well-defined and proper place. This tryone fork contains patches for
       dual_kawase blur support
       
       The package can be installed in debug mode as:
