From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio: 2020-08-08T04-50-06Z -> 2020-09-02T18-19-50Z
Date: Sat, 05 Sep 2020 07:55:16 +0000
Message-ID: <97204.patch.83644195d832@nixpkgs.nixlore.dev>
In-Reply-To: <97204@nixpkgs.nixlore.dev>
References: <97204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97204/commits/83644195d832d5c5c726fff6a575abc333a0692b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/minio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 19e228b1624c..2d7ced545737 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "minio";
-  version = "2020-08-08T04-50-06Z";
+  version = "2020-09-02T18-19-50Z";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "minio";
     rev = "RELEASE.${version}";
-    sha256 = "0l5yd3k154h3q9sc5psv80n9wpnhpj5sb3r9v9gsqcam46ljwpna";
+    sha256 = "1gw8f5xrphwq0mqrc0rh4cdvq90fpz3xapb82k2y161b7m469vwd";
   };
 
-  vendorSha256 = "1xxhvgawkj2lq39cxgl4l5v41m6nsask79n2cxfpcgb00fqq147x";
+  vendorSha256 = "0zzx6i9lmxh2r5ww8lnx0w23x6j1bb0bpkisprh5q85y3xbz0x6x";
 
   doCheck = false;
 
