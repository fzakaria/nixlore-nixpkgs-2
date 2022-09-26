From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silenthound: dont use a alias
Date: Mon, 26 Sep 2022 15:00:53 +0000
Message-ID: <193046.patch.a7946aa3592a@nixpkgs.nixlore.dev>
In-Reply-To: <193046@nixpkgs.nixlore.dev>
References: <193046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193046/commits/a7946aa3592abe66a840efae28c39b80483a61a9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/silenthound/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/silenthound/default.nix b/pkgs/tools/security/silenthound/default.nix
index d1a86adf0189..92b651bc9a83 100644
--- a/pkgs/tools/security/silenthound/default.nix
+++ b/pkgs/tools/security/silenthound/default.nix
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     colorama
-    ldap
+    python-ldap
   ];
 
   dontBuild = true;
