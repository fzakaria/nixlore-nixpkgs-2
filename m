From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] wiretrustee: 0.2.3 -> 0.3.0
Date: Fri, 08 Oct 2021 21:47:59 +0000
Message-ID: <141032.patch.d234d43c5ad8@nixpkgs.nixlore.dev>
In-Reply-To: <141032@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032/commits/d234d43c5ad85a648a57d675025c08f8d5aedf33
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wiretrustee/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
index a9fc1a551f56..7de1a03b56eb 100644
--- a/pkgs/tools/networking/wiretrustee/default.nix
+++ b/pkgs/tools/networking/wiretrustee/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "wiretrustee";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "wiretrustee";
     repo = "wiretrustee";
     rev = "v${version}";
-    sha256 = "051c234rvjjkadjhwxs7x3lph40pidvkx7si1cvsrlcnyjrcddcy";
+    sha256 = "11crspy55kgsqnh64xa4dbmagyiy871q7klzassgpiqlcpbsfz88";
   };
 
-  vendorSha256 = "1sz5lbw0cvzspg19n45x8kx5xhs26hf2a726ls1byc6r5cg52hcw";
+  vendorSha256 = "13yfh3ylm9pyqjrhwdkl8hk5rr7d2bgi6n2xcy1aw1b674fk5713";
 
   # Fails with:
   # - Failed to write to log, can't make directories for new logfile: mkdir /var: permission denied
