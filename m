From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] picom-next: addid lib, fetchFromGithub imports
Date: Tue, 19 Oct 2021 05:14:29 +0000
Message-ID: <142171.patch.27f1bb269df0@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/27f1bb269df0d48a0455027f06ef94f9d6e82dbb
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-next.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index fb0f2e05adfe..d61e123de7eb 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -1,4 +1,4 @@
-{ picom }:
+{ picom, lib, fetchFromGithub }:
 
 picom.overrideAttrs (oldAttrs: rec {
   pname = "picom-next";
