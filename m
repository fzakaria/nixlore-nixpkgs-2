From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.hdfs: remove obsolete comment
Date: Sun, 27 Aug 2023 22:29:37 +0000
Message-ID: <251851.patch.0ae0833be384@nixpkgs.nixlore.dev>
In-Reply-To: <251851@nixpkgs.nixlore.dev>
References: <251851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251851/commits/0ae0833be38435ea9d80f1a8e75bfbde9b259cdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdfs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
index da1a278a64dfc..45bd4faf4462f 100644
--- a/pkgs/development/python-modules/hdfs/default.nix
+++ b/pkgs/development/python-modules/hdfs/default.nix
@@ -11,7 +11,6 @@
 
 buildPythonPackage rec {
   pname = "hdfs";
-  # See https://github.com/mtth/hdfs/issues/176.
   version = "2.7.2";
 
   src = fetchFromGitHub {
