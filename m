From: "Diego Pontoriero" <74719+diegs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.4.4 -> 0.5.0
Date: Thu, 17 Sep 2020 22:45:34 +0000
Message-ID: <98182.patch.4b409ffc5aab@nixpkgs.nixlore.dev>
In-Reply-To: <98182@nixpkgs.nixlore.dev>
References: <98182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98182/commits/4b409ffc5aab7438446eb4d2f6cb380487ffc833
X-GitHub-Login: diegs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gopls/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/gopls/default.nix b/pkgs/development/tools/gopls/default.nix
index 4ce65518a856..1e750a2dec50 100644
--- a/pkgs/development/tools/gopls/default.nix
+++ b/pkgs/development/tools/gopls/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "gopls";
-  version = "0.4.4";
+  version = "0.5.0";
 
   src = fetchgit {
     rev = "gopls/v${version}";
     url = "https://go.googlesource.com/tools";
-    sha256 = "1h4ica6rwrdp5wg4ybpzvyvszj4m5l6w9hpvd9r2qcd9qdnqlykf";
+    sha256 = "150jg1qmdszfvh1x5fagawgc24xy19xjg9y1hq3drwy7lfdnahmq";
   };
 
   modRoot = "gopls";
-  vendorSha256 = "175051d858lsdir2hj5qcimp6hakbi9grpws1ssvk3r2jna27x1z";
+  vendorSha256 = "1s3d4hnbw0mab7njck79qmgkjn87vs4ffk44zk2qdrzqjjlqq5iv";
 
   doCheck = false;
 
