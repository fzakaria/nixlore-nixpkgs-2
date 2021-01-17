From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocksdb: fix output hash
Date: Sun, 17 Jan 2021 13:57:23 +0000
Message-ID: <109633.patch.feea22fadbb4@nixpkgs.nixlore.dev>
In-Reply-To: <109633@nixpkgs.nixlore.dev>
References: <109633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109633/commits/feea22fadbb4231eb90d4c7d5550b034cb615980
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocksdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index a2c91aca7001..efe7c0a8852a 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = "facebook";
     repo = pname;
     rev = "v${version}";
-    sha256 = "07n54dis7jy1jinxqf4qlgm35bgvpvaz3irdqr39qxz68hblhfii";
+    sha256 = "12ynm6ccbp6r2z71p0mvipas41928iyil12sklnafdykxgwdyv3b";
   };
 
   nativeBuildInputs = [ cmake ninja ];
