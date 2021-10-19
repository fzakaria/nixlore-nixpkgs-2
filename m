From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] picom-next: removed unnecessary fetchFromGithub
Date: Tue, 19 Oct 2021 05:14:27 +0000
Message-ID: <142171.patch.5b5be9e83319@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/5b5be9e83319fa4a4408d9bc256c984c5c822302
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-next.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index 1215ea15ed79..493347cbda54 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, picom }:
+{ picom }:
 
 picom.overrideAttrs (oldAttrs: rec {
   pname = "picom-next";
