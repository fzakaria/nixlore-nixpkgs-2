From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] prometheus-aws-s3-exporter: 0.3.0 -> 0.4.1
Date: Tue, 11 May 2021 20:57:25 +0000
Message-ID: <122637.patch.6a66ae84d480@nixpkgs.nixlore.dev>
In-Reply-To: <122637@nixpkgs.nixlore.dev>
References: <122637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122637/commits/6a66ae84d480a34adff6aa8c26e31ace97fbb2e1
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix b/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
index af58a6ebe947..e93db302552f 100644
--- a/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   pname = "aws-s3-exporter";
-  version = "0.3.0";
+  version = "0.4.1";
 
   goPackagePath = "github.com/ribbybibby/s3_exporter";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner = "ribbybibby";
     repo = "s3_exporter";
     rev = "v${version}";
-    sha256 = "062qi4rfqkxwknncwcvx4g132bxhkn2bhbxi4l90wl93v6sdp9l2";
+    sha256 = "01g4k5wrbc2ggxkn4yqd2v0amw8yl5dbcfwi4jm3kqkihrf0rbiq";
   };
 
   doCheck = true;
