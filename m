From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rocksdb: 6.14.6 -> 6.15.2
Date: Sun, 17 Jan 2021 13:57:22 +0000
Message-ID: <109633.patch.676627abaaae@nixpkgs.nixlore.dev>
In-Reply-To: <109633@nixpkgs.nixlore.dev>
References: <109633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109633/commits/676627abaaae24a7e6d587255b81111521f4d92a
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocksdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index d6f685ff4dee..a2c91aca7001 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rocksdb";
-  version = "6.14.6";
+  version = "6.15.2";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0cp0jgzwkwamykgnmsg0zvzakq58f1ihs7lslnn4nh4p9gm75rq5";
+    sha256 = "07n54dis7jy1jinxqf4qlgm35bgvpvaz3irdqr39qxz68hblhfii";
   };
 
   nativeBuildInputs = [ cmake ninja ];
