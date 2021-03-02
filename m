From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] awscli: 1.19.17 -> 1.19.18
Date: Tue, 02 Mar 2021 15:59:22 +0000
Message-ID: <114865.patch.7b2c2013802f@nixpkgs.nixlore.dev>
In-Reply-To: <114865@nixpkgs.nixlore.dev>
References: <114865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114865/commits/7b2c2013802f84d76a23aca5354c09dd2b76e2fb
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index a513b3587f7e..41c5a72cf4c4 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -28,11 +28,11 @@ let
 in
 with py.pkgs; buildPythonApplication rec {
   pname = "awscli";
-  version = "1.19.17"; # N.B: if you change this, change botocore and boto3 o a matching version too
+  version = "1.19.18"; # N.B: if you change this, change botocore and boto3 o a matching version too
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-YdkkeE2POxeHgaGjp0ufzbP/Lqvt4ytStHkRZ+2KsTs=";
+    sha256 = "sha256-K+Q2IXMHywtyyjPz1jtkFAHy9vkSFH4znjdD+0GnU1o=";
   };
 
   # https://github.com/aws/aws-cli/issues/4837
