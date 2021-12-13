From: "Robert Elles" <elles.robert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] latest tilt version
Date: Mon, 13 Dec 2021 13:33:42 +0000
Message-ID: <150533.patch.67cf1dd6091a@nixpkgs.nixlore.dev>
In-Reply-To: <150533@nixpkgs.nixlore.dev>
References: <150533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150533/commits/67cf1dd6091ab6593fe469ebd431428551e7c5f9
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/tilt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 540a7751fcf5..d34f4e3373de 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -5,13 +5,13 @@ buildGoModule rec {
   /* Do not use "dev" as a version. If you do, Tilt will consider itself
     running in development environment and try to serve assets from the
     source tree, which is not there once build completes.  */
-  version = "0.23.2";
+  version = "0.23.3";
 
   src = fetchFromGitHub {
     owner  = "tilt-dev";
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "sha256:1fbk93q8dv5fgz3dsaik6s7kng4l5bs8g0nn4g19dahv76qkwall";
+    sha256 = "sha256:1612yrlsajl1j95zh057k82nzz492a9p1cgamph4m84zpm0v67jc";
   };
   vendorSha256 = null;
 
