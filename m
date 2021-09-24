From: "Griffin Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.cfn-lint: 0.53.1 -> 0.54.2
Date: Fri, 24 Sep 2021 14:10:39 +0000
Message-ID: <139330.patch.9c82b5df3dac@nixpkgs.nixlore.dev>
In-Reply-To: <139330@nixpkgs.nixlore.dev>
References: <139330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139330/commits/9c82b5df3dac645882a6b465d71c069b7d68db81
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-lint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index f0769f57275a..fd8d0bf73126 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -93,5 +93,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/aws-cloudformation/cfn-python-lint";
     changelog = "https://github.com/aws-cloudformation/cfn-python-lint/blob/master/CHANGELOG.md";
     license = licenses.mit;
+    maintainers = with maintainers; [ glittershark ];
   };
 }
