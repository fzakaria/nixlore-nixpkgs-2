From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dendrite: 0.10.1 -> 0.10.2
Date: Sat, 08 Oct 2022 08:08:19 +0000
Message-ID: <195053.patch.1482698eeb67@nixpkgs.nixlore.dev>
In-Reply-To: <195053@nixpkgs.nixlore.dev>
References: <195053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195053/commits/1482698eeb671025a3e0376097fdf4476251c6ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dendrite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
index 51b3abce6f61..1ebd05870d82 100644
--- a/pkgs/servers/dendrite/default.nix
+++ b/pkgs/servers/dendrite/default.nix
@@ -3,16 +3,16 @@
 
 buildGoModule rec {
   pname = "matrix-dendrite";
-  version = "0.10.1";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "dendrite";
     rev = "v${version}";
-    sha256 = "sha256-o+vdxjxbgTPhXtmjrMXf/kBGYaaF3nvVnrG+PGnaM70=";
+    sha256 = "sha256-BqaL3UbwjwaLA4qeL8hTw1pgOzZHdQiHmkFYmUnysSk=";
   };
 
-  vendorSha256 = "sha256-sd2frDxtMd0YUVCCQGaNYU7KopZQC1Ld5OHnjttTrgA=";
+  vendorSha256 = "sha256-+BdVXRl+6RtEAeX0MLxd+upB39I2F2bGuiaO1WQbfxw=";
 
   # some tests are racy, re-enable once upstream has fixed them
   doCheck = false;
