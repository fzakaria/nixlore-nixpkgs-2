From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssm-session-manager-plugin: 1.2.331.0 -> 1.2.398.0
Date: Tue, 10 Jan 2023 19:35:37 +0000
Message-ID: <210082.patch.9c00800a68f2@nixpkgs.nixlore.dev>
In-Reply-To: <210082@nixpkgs.nixlore.dev>
References: <210082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210082/commits/9c00800a68f2961e464240902407bcb27f53fa72
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/ssm-session-manager-plugin/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
index fb74efd47ef5..93040240a1e3 100644
--- a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
+++ b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
@@ -6,15 +6,15 @@
 
 buildGo120Package rec {
   pname = "ssm-session-manager-plugin";
-  version = "1.2.331.0";
+  version = "1.2.398.0";
 
-  goPackagePath = "github.com/aws/SSMCLI";
+  goPackagePath = "github.com/aws/session-manager-plugin";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "session-manager-plugin";
     rev = version;
-    sha256 = "MnTiczFdiP9Xn9fkElVp6tPl7K7PWNyOGjsyLnQHreY=";
+    sha256 = "ufNnr/sxOHUDUsGXwxp1yloVAI6DMtuEdjcQZ2XaHRg=";
   };
 
   postPatch = ''
