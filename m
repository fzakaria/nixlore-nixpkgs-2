From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: use python-dateutil directly
Date: Wed, 20 Apr 2022 19:20:12 +0000
Message-ID: <169474.patch.df873bb84f62@nixpkgs.nixlore.dev>
In-Reply-To: <169474@nixpkgs.nixlore.dev>
References: <169474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169474/commits/df873bb84f6212a30c25eaee662095d615a35ae0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index 25d47dbb3894..061981672d95 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -52,7 +52,7 @@ with py.pkgs; buildPythonApplication rec {
     rsa
     ruamel-yaml
     wcwidth
-    dateutil
+    python-dateutil
     jmespath
     urllib3
   ];
