From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] Update pkgs/applications/window-managers/i3/rounded.nix
Date: Tue, 24 May 2022 00:38:52 +0000
Message-ID: <174215.patch.ddf0c8df3196@nixpkgs.nixlore.dev>
In-Reply-To: <174215@nixpkgs.nixlore.dev>
References: <174215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174215/commits/ddf0c8df319651680769ff06e92c969f8a474b15
X-GitHub-Login: xorwyrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/rounded.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/rounded.nix b/pkgs/applications/window-managers/i3/rounded.nix
index cbf2b540fadd..6ab3c29387f5 100644
--- a/pkgs/applications/window-managers/i3/rounded.nix
+++ b/pkgs/applications/window-managers/i3/rounded.nix
@@ -2,7 +2,7 @@
 
 i3.overrideAttrs (oldAttrs: rec {
   pname = "i3-rounded";
-  version = "unstable-4.20.1";
+  version = "unstable-2021-10-03";
 
   src = fetchFromGitHub {
     owner = "LinoBigatti";
