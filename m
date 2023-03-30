From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: update source repository owner
Date: Thu, 30 Mar 2023 20:42:10 +0000
Message-ID: <223958.patch.9196136a9791@nixpkgs.nixlore.dev>
In-Reply-To: <223958@nixpkgs.nixlore.dev>
References: <223958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223958/commits/9196136a9791ff2e4e8f97619322ffc8374d420f
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/window-managers/gamescope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
index 20a6a59e0c8f..cd8c6e6806ed 100644
--- a/pkgs/applications/window-managers/gamescope/default.nix
+++ b/pkgs/applications/window-managers/gamescope/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchFromGitHub {
-    owner = "Plagman";
+    owner = "ValveSoftware";
     repo = "gamescope";
     rev = "refs/tags/${version}";
     hash = "sha256-2gn6VQfmwwl86mmnRh+J1uxSIpA5x/Papq578seJ3n8=";
@@ -133,7 +133,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "SteamOS session compositing window manager";
-    homepage = "https://github.com/Plagman/gamescope";
+    homepage = "https://github.com/ValveSoftware/gamescope";
     license = licenses.bsd2;
     maintainers = with maintainers; [ nrdxp pedrohlc Scrumplex zhaofengli ];
     platforms = platforms.linux;
