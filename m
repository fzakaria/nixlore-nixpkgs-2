From: "Robert Elles" <elles.robert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] update tilt to the latest version
Date: Mon, 13 Dec 2021 13:33:41 +0000
Message-ID: <150533.patch.786e93199985@nixpkgs.nixlore.dev>
In-Reply-To: <150533@nixpkgs.nixlore.dev>
References: <150533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150533/commits/786e93199985a5d775bbdfdb4cbb157ce9d7f366
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/tilt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 9434a2a16918..540a7751fcf5 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -5,13 +5,13 @@ buildGoModule rec {
   /* Do not use "dev" as a version. If you do, Tilt will consider itself
     running in development environment and try to serve assets from the
     source tree, which is not there once build completes.  */
-  version = "0.23.1";
+  version = "0.23.2";
 
   src = fetchFromGitHub {
     owner  = "tilt-dev";
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "sha256:1wvq6slgcqmjz379wkxzk13m02g423hnzlwvv5zz1wg1mzfy1522";
+    sha256 = "sha256:1fbk93q8dv5fgz3dsaik6s7kng4l5bs8g0nn4g19dahv76qkwall";
   };
   vendorSha256 = null;
 
