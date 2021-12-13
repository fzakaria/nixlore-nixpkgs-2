From: "Robert" <elles.robert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remove extra line
Date: Mon, 13 Dec 2021 13:33:44 +0000
Message-ID: <150533.patch.917d065fcecf@nixpkgs.nixlore.dev>
In-Reply-To: <150533@nixpkgs.nixlore.dev>
References: <150533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150533/commits/917d065fcecff183cc1d69a3e47dc4b17da3b30a
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/tilt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 02c567353e5c..d34f4e3373de 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -5,7 +5,6 @@ buildGoModule rec {
   /* Do not use "dev" as a version. If you do, Tilt will consider itself
     running in development environment and try to serve assets from the
     source tree, which is not there once build completes.  */
-
   version = "0.23.3";
 
   src = fetchFromGitHub {
