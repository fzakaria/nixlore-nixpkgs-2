From: "simonzkl" <110235118+simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilt: 0.30.13 -> 0.31.1
Date: Fri, 10 Feb 2023 12:25:04 +0000
Message-ID: <215680.patch.f3e3b5f1982f@nixpkgs.nixlore.dev>
In-Reply-To: <215680@nixpkgs.nixlore.dev>
References: <215680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215680/commits/f3e3b5f1982ffc329618d2727ee5c067d1992790
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/tilt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 19aaa36c7eb6..9f3611b0e9f2 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -5,13 +5,13 @@ buildGoModule rec {
   /* Do not use "dev" as a version. If you do, Tilt will consider itself
     running in development environment and try to serve assets from the
     source tree, which is not there once build completes.  */
-  version = "0.30.13";
+  version = "0.31.1";
 
   src = fetchFromGitHub {
     owner  = "tilt-dev";
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "sha256-W67aQIXp2TOtZuccjQUGC9gNtvdyUNWuU7VM2LOFkCg=";
+    sha256 = "sha256-605owrEvWKUutwrad6B8rnaNWeHud1hINGr4IgDRbx8=";
   };
   vendorSha256 = null;
 
