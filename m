From: "Andrea Bedini" <andrea@andreabedini.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aws-sam-cli: remove andreabedini from maintainers
Date: Fri, 12 Feb 2021 06:40:39 +0000
Message-ID: <112863.patch.ce4a9f4c4951@nixpkgs.nixlore.dev>
In-Reply-To: <112863@nixpkgs.nixlore.dev>
References: <112863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112863/commits/ce4a9f4c49516ea5bb3a7558baa6793cc9a02b14
X-GitHub-Login: andreabedini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/aws-sam-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 8a48b43312eb..402e12efab0f 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -96,6 +96,6 @@ buildPythonApplication rec {
     homepage = "https://github.com/awslabs/aws-sam-cli";
     description = "CLI tool for local development and testing of Serverless applications";
     license = licenses.asl20;
-    maintainers = with maintainers; [ andreabedini lo1tuma ];
+    maintainers = with maintainers; [ lo1tuma ];
   };
 }
