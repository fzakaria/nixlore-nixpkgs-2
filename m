From: "David Birks" <david@birks.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilt: 0.17.2 -> 0.17.9
Date: Thu, 22 Oct 2020 22:57:33 +0000
Message-ID: <101424.patch.729268d9c04d@nixpkgs.nixlore.dev>
In-Reply-To: <101424@nixpkgs.nixlore.dev>
References: <101424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101424/commits/729268d9c04d3c13a61e8acdd3871ed7a021e34f
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/tilt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index c3ec58df35d4..a4666d35c84d 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -5,13 +5,13 @@ buildGoModule rec {
   /* Do not use "dev" as a version. If you do, Tilt will consider itself
     running in development environment and try to serve assets from the
     source tree, which is not there once build completes.  */
-  version = "0.17.2";
+  version = "0.17.9";
 
   src = fetchFromGitHub {
     owner  = "tilt-dev";
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "0wiqnlam4f7085n3djvb5phhvw9df61bj8w6c5rcpffykg33vhmi";
+    sha256 = "0gp2fw1czpzap15ks9w82mgk0a4lcrl98qnhac6b2cvjnckcrxnb";
   };
   vendorSha256 = null;
 
