From: "AmineChikhaoui" <amine@chikhaoui.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec2-amis: add NixOS 20.09 AMIs
Date: Mon, 26 Oct 2020 01:50:15 +0000
Message-ID: <101723.patch.8b5a4011e09e@nixpkgs.nixlore.dev>
In-Reply-To: <101723@nixpkgs.nixlore.dev>
References: <101723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101723/commits/8b5a4011e09e8124b8daf8a383007daf7bf1f790
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #101694

(cherry picked from commit 2d79a21691ffcd6d8452608e3a43e8a4d9eb2caa)
---
 nixos/modules/virtualisation/ec2-amis.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-amis.nix b/nixos/modules/virtualisation/ec2-amis.nix
index 24de8cf1afbf..a4c23557ee66 100644
--- a/nixos/modules/virtualisation/ec2-amis.nix
+++ b/nixos/modules/virtualisation/ec2-amis.nix
@@ -329,5 +329,24 @@ let self = {
   "20.03".ap-east-1.hvm-ebs = "ami-0d18fdd309cdefa86";
   "20.03".sa-east-1.hvm-ebs = "ami-09859378158ae971d";
 
-  latest = self."20.03";
+  # 20.09beta1430.f5ad6d9f774
+  "20.09".eu-west-1.hvm-ebs = "ami-0e51504d15dabd99b";
+  "20.09".eu-west-2.hvm-ebs = "ami-0e27b16e926c09a4b";
+  "20.09".eu-west-3.hvm-ebs = "ami-05c0d6c903e7f7be5";
+  "20.09".eu-central-1.hvm-ebs = "ami-0aa77d86c202806d9";
+  "20.09".eu-north-1.hvm-ebs = "ami-084e3272fd1887087";
+  "20.09".us-east-1.hvm-ebs = "ami-049e90bd3fd249c4c";
+  "20.09".us-east-2.hvm-ebs = "ami-071b7665deabba0c8";
+  "20.09".us-west-1.hvm-ebs = "ami-087859a5da4c2b4b2";
+  "20.09".us-west-2.hvm-ebs = "ami-056bcd4ab33365c6f";
+  "20.09".ca-central-1.hvm-ebs = "ami-0ec14bf2ff2667e35";
+  "20.09".ap-southeast-1.hvm-ebs = "ami-01b5c4c07e40abd89";
+  "20.09".ap-southeast-2.hvm-ebs = "ami-0bc9b17a79a437b62";
+  "20.09".ap-northeast-1.hvm-ebs = "ami-0603d7581ae63e714";
+  "20.09".ap-northeast-2.hvm-ebs = "ami-0c88ca122764e71f3";
+  "20.09".ap-south-1.hvm-ebs = "ami-082ef1da872438bd8";
+  "20.09".ap-east-1.hvm-ebs = "ami-00fcf67b1d52c1ec4";
+  "20.09".sa-east-1.hvm-ebs = "ami-0f448178b49881f13";
+
+  latest = self."20.09";
 }; in self
