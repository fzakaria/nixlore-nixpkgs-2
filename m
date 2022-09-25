From: =?utf-8?q?Zolt=C3=A1n_Reegn?= <zoltan.reegn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] awscli: 1.25.42 -> 1.25.81
Date: Sun, 25 Sep 2022 21:19:33 +0000
Message-ID: <192949.patch.9db2f5058264@nixpkgs.nixlore.dev>
In-Reply-To: <192949@nixpkgs.nixlore.dev>
References: <192949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192949/commits/9db2f5058264a23d6ba6318e140c73592a55affb
X-GitHub-Login: reegnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index df3953b030fd..31784dc7c849 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -35,11 +35,11 @@ let
 in
 with py.pkgs; buildPythonApplication rec {
   pname = "awscli";
-  version = "1.25.42"; # N.B: if you change this, change botocore and boto3 to a matching version too
+  version = "1.25.81"; # N.B: if you change this, change botocore and boto3 to a matching version too
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5DH3Ik0DHmHfZ+XfFjmC2CL5WRoA9ENgzDeYfCgwtTI=";
+    hash = "sha256-TLL4oS0ncq3poJMSXzm9xIQ0UCgT1jJqOecH1ztH2Qs=";
   };
 
   # https://github.com/aws/aws-cli/issues/4837
